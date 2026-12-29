#!/usr/bin/env python3
"""test_python_logic.py — Unit tests for gather/compile helper logic."""

import importlib.util
import os
import sys
import tempfile
import unittest

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def load_module(name, filename):
    path = os.path.join(ROOT, "src", filename)
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


gather = load_module("gather_logic", "gather.py")
compile_mod = load_module("compile_logic", "compile.py")


def source_list(count):
    return "".join(f"**Title:** Source {i}\n" for i in range(count))


class GatherLogicTests(unittest.TestCase):
    def test_is_usable_requires_five_titles(self):
        self.assertFalse(gather.is_usable(None))
        self.assertFalse(gather.is_usable(""))
        self.assertFalse(gather.is_usable(source_list(4)))
        self.assertTrue(gather.is_usable(source_list(5)))
        self.assertTrue(gather.is_usable(source_list(10)))

    def test_existing_is_valid(self):
        with tempfile.TemporaryDirectory() as tmp:
            valid = os.path.join(tmp, "valid.md")
            with open(valid, "w") as f:
                f.write("# Sources\n\n**Title:** A\n")
            self.assertTrue(gather.existing_is_valid(valid))

            placeholder = os.path.join(tmp, "placeholder.md")
            with open(placeholder, "w") as f:
                f.write("_Gathering failed — try again._\n")
            self.assertFalse(gather.existing_is_valid(placeholder))

            self.assertFalse(gather.existing_is_valid(os.path.join(tmp, "missing.md")))


class CompileLogicTests(unittest.TestCase):
    def test_rewrite_accepted_requires_complete_guide(self):
        original = "# Guide\n\n" + ("content " * 200)  # ~1000+ chars
        accepted = "# Guide\n\n## Section\n\n" + ("content " * 300)
        self.assertTrue(compile_mod.rewrite_accepted(accepted, original))
        self.assertFalse(compile_mod.rewrite_accepted("too short", original))
        self.assertFalse(compile_mod.rewrite_accepted("# Only a title\n", original))
        no_heading = "x" * (len(original) // 2 + 10)
        self.assertFalse(compile_mod.rewrite_accepted(no_heading, original))


if __name__ == "__main__":
    sys.exit(unittest.main(verbosity=2))