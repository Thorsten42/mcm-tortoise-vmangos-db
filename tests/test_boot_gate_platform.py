import sys
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools" / "db"))
import boot_gate


class RuntimeFiles(unittest.TestCase):
    def test_windows_needs_libmysql(self):
        self.assertEqual(boot_gate.required_runtime_files("win32"), ("libmysql.dll",))

    def test_linux_needs_no_dll(self):
        self.assertEqual(boot_gate.required_runtime_files("linux"), ())


if __name__ == "__main__":
    unittest.main()
