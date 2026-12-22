-- 48: creature_template flags the vmangos row carries and the TW row leaves out, where the core's own script needs them.
-- Tesla Coil 16218 (Thaddius): FLOATING (0x20000000, Creature.cpp: MOVEFLAG_DISABLE_GRAVITY on spawn) so the lightning beam aims at it.
UPDATE `creature_template` SET `static_flags1` = `static_flags1` | 536870912 WHERE `entry` = 16218;

-- Stalagg 15929 / Feugen 15930 (Thaddius): the vmangos row carries CREATURE_STATIC_FLAG_UNKILLABLE (8), which holds a creature at 1 hp so it never dies;
-- the Turtle rows run their death scripts (1592903 / 1593003) from a real death, so the flag must go.
UPDATE `creature_template` SET `static_flags1` = `static_flags1` & ~8 WHERE `entry` IN (15929, 15930);

-- Victor Nefarius 10162 (Blackwing Lair): the converted row carries CREATURE_STATIC_FLAG_IMMUNE_TO_PC (0x20) from the Tortoise unit flag 0x100.
-- The core refuses every attack of a creature flagged immune to players against a player (Unit.cpp), so Victor never takes a victim after the barrier,
-- his UpdateAI returns at once and Shadow Command, the drakes and the blink never run. The module never clears the flag; the row must not set it.
UPDATE `creature_template` SET `static_flags1` = `static_flags1` & ~32 WHERE `entry` = 10162;
