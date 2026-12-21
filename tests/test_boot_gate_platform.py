# SPDX-License-Identifier: GPL-2.0-or-later
import sys
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools" / "db"))
import boot_gate


class RuntimeFiles(unittest.TestCase):
    def test_windows_needs_client_library(self):
        self.assertEqual(boot_gate.required_runtime_files("win32"), ("libmysql.dll|libmariadb*.dll",))

    def test_either_client_library_name_is_accepted(self):
        import tempfile
        spec = boot_gate.required_runtime_files("win32")[0]
        for name, ok in (("libmysql.dll", True), ("libmariadb.dll", True), ("libmariadb-3.dll", True), ("other.dll", False)):
            with tempfile.TemporaryDirectory() as d:
                (Path(d) / name).write_bytes(b"")
                self.assertEqual(boot_gate.runtime_file_present(Path(d), spec), ok, name)

    def test_linux_needs_no_dll(self):
        self.assertEqual(boot_gate.required_runtime_files("linux"), ())


class _Reached(Exception):
    pass


class GatePath(unittest.TestCase):
    """Runs main() itself against a server dir; the Windows rule is forced so it holds on any host."""

    def _run(self, dll):
        import tempfile
        from unittest import mock
        with tempfile.TemporaryDirectory() as d:
            d = Path(d)
            (d / "bin").mkdir()
            (d / "bin" / "mangosd.exe").write_bytes(b"")
            if dll:
                (d / "bin" / dll).write_bytes(b"")
            (d / "mangosd.conf.dist").write_text('DataDir = "x"\n', encoding="utf-8")
            argv = ["boot_gate.py", "--db", "x", "--conf-template", str(d / "mangosd.conf.dist"),
                    "--mangosd", str(d / "bin" / "mangosd.exe"), "--work-dir", str(d / "w")]
            with mock.patch.object(sys, "argv", argv), \
                 mock.patch.object(boot_gate, "required_runtime_files", lambda: ("libmysql.dll|libmariadb*.dll",)), \
                 mock.patch.object(boot_gate.subprocess, "Popen", side_effect=_Reached):
                try:
                    return boot_gate.main()
                except _Reached:
                    return "reached-launch"

    def test_missing_client_library_stops(self):
        self.assertEqual(self._run(None), 2)

    def test_libmariadb_passes_to_launch(self):
        self.assertEqual(self._run("libmariadb.dll"), "reached-launch")

    def test_libmysql_passes_to_launch(self):
        self.assertEqual(self._run("libmysql.dll"), "reached-launch")


if __name__ == "__main__":
    unittest.main()


    def test_bots_config_beside_the_template_is_copied_next_to_the_gate_config(self):
        import tempfile
        from unittest import mock
        with tempfile.TemporaryDirectory() as d:
            d = Path(d)
            (d / "bin").mkdir()
            (d / "bin" / "mangosd.exe").write_bytes(b"")
            (d / "bin" / "libmariadb.dll").write_bytes(b"")
            (d / "mangosd.conf.dist").write_text('DataDir = "x"\n', encoding="utf-8")
            (d / "aiplayerbot.conf").write_text("AiPlayerbot.Enabled = 1\n", encoding="utf-8")
            argv = ["boot_gate.py", "--db", "x", "--conf-template", str(d / "mangosd.conf.dist"),
                    "--mangosd", str(d / "bin" / "mangosd.exe"), "--work-dir", str(d / "w")]
            with mock.patch.object(sys, "argv", argv), \
                 mock.patch.object(boot_gate, "required_runtime_files", lambda: ("libmysql.dll|libmariadb*.dll",)), \
                 mock.patch.object(boot_gate.subprocess, "Popen", side_effect=_Reached):
                with self.assertRaises(_Reached):
                    boot_gate.main()
            self.assertEqual((d / "w" / "aiplayerbot.conf").read_text(encoding="utf-8"), "AiPlayerbot.Enabled = 1\n")
