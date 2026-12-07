"""Structural regression tests for parametric CAD source."""
from __future__ import annotations
import importlib.util
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SPEC = importlib.util.spec_from_file_location("validate_cad", ROOT / "scripts" / "validate_cad.py")
if SPEC is None or SPEC.loader is None:
    raise RuntimeError("Unable to load CAD validator")
MODULE = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(MODULE)

class CadSourceTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls) -> None:
        cls.source = (ROOT / "cad" / "zhelm.scad").read_text(encoding="utf-8")
    def test_source_passes(self) -> None:
        self.assertEqual(MODULE.validate_source(self.source), [])
    def test_missing_module_fails(self) -> None:
        altered = self.source.replace("module visor()", "module visor_removed()", 1)
        self.assertTrue(any("Required module missing: visor" in e for e in MODULE.validate_source(altered)))
    def test_unbalanced_delimiter_fails(self) -> None:
        self.assertTrue(any("Unclosed delimiter" in e for e in MODULE.validate_source(self.source + "{")))
    def test_protected_brand_fails(self) -> None:
        self.assertTrue(any("Protected character/brand" in e for e in MODULE.validate_source(self.source + "\n// Iron Man")))
    def test_top_level_assembly_required(self) -> None:
        altered = self.source.replace("assembly();", "// removed", 1)
        self.assertTrue(any("Top-level assembly()" in e for e in MODULE.validate_source(altered)))

if __name__ == "__main__":
    unittest.main()
