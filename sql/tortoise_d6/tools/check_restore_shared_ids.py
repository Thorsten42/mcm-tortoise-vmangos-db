#!/usr/bin/env python3
"""Checks the lab restore scripts sql/d6/*_restore.sql against the conditions they delete by id.

A restore may not delete a condition id that
  - another migration in sql/d6 (not a restore, not its own) inserts: another script's rows name it, so it
    stays (this covers every id two or more restores deleted for rows they share), or
  - its own <name>_as_rows.sql (or <name>.sql where there is no as_rows) does not insert but deletes outright:
    the as_rows already cleared it, so the restore's DELETE could only remove what someone else wrote.
A range delete (condition_entry BETWEEN .. OR ..) AND condition_entry NOT IN (..) must list in its NOT IN
every id of its ranges another migration inserts.
An id its own migration neither inserts nor clears (written by a line update for the same rows) keeps its
DELETE; so does one the restore inserts again itself.

Reports every id that breaks one of these, per script; exit 1 if there is any.
Usage: python check_restore_shared_ids.py [--fix]   (--fix rewrites the restores, keeping their line endings)
"""
import collections
import glob
import os
import re
import sys

D6 = os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..'))

# DELETE FROM conditions WHERE condition_entry = N  /  IN (N, ...): the id forms only
RESTORE_DEL = re.compile(r'DELETE\s+FROM\s+`?conditions`?\s+WHERE\s+`?condition_entry`?\s*(=\s*(\d+)|IN\s*\(([\d,\s]+)\))', re.I)
# DELETE FROM conditions WHERE (condition_entry BETWEEN a AND b OR ...) AND condition_entry NOT IN (...)
RANGE_DEL = re.compile(r'DELETE\s+FROM\s+`?conditions`?\s+WHERE\s+\(((?:\s*(?:OR\s+)?`?condition_entry`?\s+BETWEEN\s+\d+\s+AND\s+\d+)+)\s*\)'
                       r'\s+AND\s+`?condition_entry`?\s+NOT\s+IN\s*\(([\d,\s]+)\)', re.I)
# the same, with nothing after the id part: an unconditional delete
PLAIN_DEL = re.compile(RESTORE_DEL.pattern + r'\s*;', re.I)
INSERT = re.compile(r'INSERT\s+(?:IGNORE\s+)?INTO\s+`?conditions`?\s*\(([^)]*)\)\s*(VALUES|SELECT)', re.I)


def read(path):
    with open(path, newline='', encoding='utf-8') as f:
        return f.read()


def restore_deletes(text):
    """[(match start, end of the id part, [ids])] for every id-form DELETE on conditions"""
    out = []
    for m in RESTORE_DEL.finditer(text):
        ids = [int(m.group(2))] if m.group(2) else [int(x) for x in m.group(3).split(',') if x.strip()]
        out.append((m, ids))
    return out


def top_level_first_ints(text, pos):
    """the first integer of each top-level (...) tuple from pos to the end of the statement"""
    ids, depth, i, n = [], 0, pos, len(text)
    while i < n:
        ch = text[i]
        if ch == "'":
            i += 1
            while i < n and text[i] != "'":
                i += 2 if text[i] == chr(92) else 1
        elif ch == '(':
            depth += 1
            if depth == 1:
                m = re.compile(r'\s*(\d+)\s*[,)]').match(text, i + 1)
                if m:
                    ids.append(int(m.group(1)))
        elif ch == ')':
            depth -= 1
        elif ch == ';' and depth == 0:
            break
        i += 1
    return ids


def range_deletes(text):
    """[(match, [(low, high)], {kept ids})] for every range delete on conditions"""
    out = []
    for m in RANGE_DEL.finditer(text):
        ranges = [(int(a), int(b)) for a, b in re.findall(r'BETWEEN\s+(\d+)\s+AND\s+(\d+)', m.group(1), re.I)]
        out.append((m, ranges, {int(x) for x in m.group(2).split(',') if x.strip()}))
    return out


def cleared_ids(text):
    """ids an unconditional id-form DELETE on conditions removes"""
    ids = set()
    for m in PLAIN_DEL.finditer(text):
        ids.update([int(m.group(2))] if m.group(2) else [int(x) for x in m.group(3).split(',') if x.strip()])
    return ids


def inserted_ids(text):
    ids = set()
    for m in INSERT.finditer(text):
        cols = [c.strip(' `') for c in m.group(1).split(',')]
        if cols[0] != 'condition_entry':
            raise SystemExit('conditions insert with another first column: %r' % cols[:2])
        if m.group(2).upper() == 'VALUES':
            ids.update(top_level_first_ints(text, m.end()))
        else:
            s = re.compile(r'\s*(\d+)\s*,').match(text, m.end())
            if s:
                ids.add(int(s.group(1)))
    return ids


def load():
    restores = {}
    own = {}
    ins_by_file = {}
    cleared = {}
    for f in sorted(glob.glob(os.path.join(D6, '*.sql'))):
        base = os.path.basename(f)
        text = read(f)
        if base.endswith('_restore.sql'):
            restores[base[:-len('_restore.sql')]] = text
        else:
            ins_by_file[base] = inserted_ids(text)
            cleared[base] = cleared_ids(text)
    for name in restores:
        mine = name + '_as_rows.sql'
        own[name] = mine if mine in ins_by_file else name + '.sql'
    return restores, own, ins_by_file, cleared


def analyse():
    restores, own, ins_by_file, cleared = load()
    deleted = {n: {i for _, ids in restore_deletes(t) for i in ids} for n, t in restores.items()}
    by_id = collections.defaultdict(set)
    for n, ids in deleted.items():
        for i in ids:
            by_id[i].add(n)
    bad = collections.defaultdict(dict)
    for n, ids in deleted.items():
        mine = ins_by_file.get(own[n], set())
        reinserted = inserted_ids(restores[n])
        for i in sorted(ids):
            if i in reinserted:
                continue  # the restore puts the id back itself: its DELETE clears the way for that insert
            why = []
            others = sorted(f for f, s in ins_by_file.items() if f != own[n] and i in s)
            if others:
                why.append('inserted by ' + ', '.join(others))
            if i not in mine and i in cleared.get(own[n], set()):
                why.append('not inserted but cleared by ' + own[n])
            if why:
                if len(by_id[i]) > 1:
                    why.append('also deleted by ' + ', '.join(sorted(by_id[i] - {n})))
                bad[n][i] = why
    for n, text in restores.items():
        for _, ranges, kept in range_deletes(text):
            for f, s in sorted(ins_by_file.items()):
                if f == own[n]:
                    continue
                for i in sorted(s):
                    if i not in kept and any(lo <= i <= hi for lo, hi in ranges):
                        why = bad[n].setdefault(i, ['in a range delete'])
                        if 'inserted by ' + f not in why:
                            why.append('inserted by ' + f)
    return restores, bad


def fix(restores, bad):
    changed = 0
    for n, ids in bad.items():
        path = os.path.join(D6, n + '_restore.sql')
        text = read(path)
        drop = set(ids)
        out, last = [], 0
        for m, found in restore_deletes(text):
            if not drop & set(found):
                continue
            keep = [i for i in found if i not in drop]
            # the statement: from DELETE to its terminating ';' at the end of the line
            end = text.index(';', m.end())
            if keep:
                new = text[m.start():m.start(1)] + ('= %d' % keep[0] if len(keep) == 1 and m.group(2) else 'IN (%s)' % ', '.join(map(str, keep))) + text[m.end(1):end + 1]
                out.append(text[last:m.start()])
                out.append(new)
                last = end + 1
            else:
                # drop the statement and the line break after it
                s, e = m.start(), end + 1
                while text.startswith('\r\n', e) or text.startswith('\n', e):
                    e += 2 if text.startswith('\r\n', e) else 1
                    break
                out.append(text[last:s])
                last = e
        out.append(text[last:])
        new_text = ''.join(out)
        # range deletes: the ids of their ranges another migration inserts go into their NOT IN
        shared = {i for i, why in ids.items() if any(w.startswith('inserted by ') for w in why)}
        out, last = [], 0
        for m, ranges, kept in range_deletes(new_text):
            add = {i for i in shared if i not in kept and any(lo <= i <= hi for lo, hi in ranges)}
            if add:
                out.append(new_text[last:m.start(2)])
                out.append(', '.join(map(str, sorted(kept | add))))
                last = m.end(2)
        out.append(new_text[last:])
        new_text = ''.join(out)
        if new_text != text:
            with open(path, 'w', newline='', encoding='utf-8') as f:
                f.write(new_text)
            changed += 1
    return changed


def main():
    restores, bad = analyse()
    if '--fix' in sys.argv:
        print('restores rewritten:', fix(restores, bad))
        restores, bad = analyse()
    total = sum(len(v) for v in bad.values())
    for n in sorted(bad):
        print('%s_restore.sql: %d id(s)' % (n, len(bad[n])))
        for i, why in sorted(bad[n].items()):
            print('  %d: %s' % (i, '; '.join(why)))
    print('%d id(s) in %d restore script(s)' % (total, len(bad)))
    return 1 if total else 0


if __name__ == '__main__':
    sys.exit(main())
