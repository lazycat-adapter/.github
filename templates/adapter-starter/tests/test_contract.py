"""Minimal contract tests for a LazyCat adapter repository."""

from pathlib import Path
import unittest

import yaml

ROOT = Path(__file__).resolve().parents[1]


class AdapterContractTest(unittest.TestCase):
    def test_required_files_exist(self) -> None:
        for rel in ("package.yml", "lzc-manifest.yml", "lazycat-action.yml"):
            self.assertTrue((ROOT / rel).is_file(), f"missing {rel}")

    def test_package_and_action_config_valid(self) -> None:
        pkg = yaml.safe_load((ROOT / "package.yml").read_text(encoding="utf-8"))
        self.assertTrue(pkg.get("package"))
        self.assertTrue(pkg.get("version"))

        cfg = yaml.safe_load((ROOT / "lazycat-action.yml").read_text(encoding="utf-8"))
        self.assertEqual(cfg.get("version"), 2)


if __name__ == "__main__":
    unittest.main()
