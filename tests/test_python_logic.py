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


class CompileCoverageTests(unittest.TestCase):
    def test_file_title_count_counts_markers(self):
        with tempfile.TemporaryDirectory() as tmp:
            path = os.path.join(tmp, "sources.md")
            with open(path, "w") as f:
                f.write("".join(f"**Title:** Source {i}\n" for i in range(7)))
            self.assertEqual(compile_mod.file_title_count(path), 7)

    def test_file_title_count_bold_fallback(self):
        with tempfile.TemporaryDirectory() as tmp:
            path = os.path.join(tmp, "sources.md")
            with open(path, "w") as f:
                f.write(
                    "# Sources\n\n"
                    "*   **NIST SP 800-57**\n"
                    "*   **OWASP Cheat Sheet**\n"
                    "*   **CIS Controls**\n"
                    "*   **MITRE ATT&CK**\n"
                    "*   **SANS Whitepaper**\n"
                )
            self.assertEqual(compile_mod.file_title_count(path), 5)

    def test_file_title_count_bold_fallback_ten(self):
        with tempfile.TemporaryDirectory() as tmp:
            path = os.path.join(tmp, "sources.md")
            lines = []
            for i in range(10):
                lines.append(f"*   **Resource {i}**\n")
                lines.append(f"    *   **Type:** Guide\n")
                lines.append(f"    *   **Author/Org:** Example Org\n")
                lines.append(f"    *   **URL:** https://example.com/{i}\n")
                lines.append(f"    *   **Description:** Test resource {i}\n")
            with open(path, "w") as f:
                f.write("".join(lines))
            self.assertEqual(compile_mod.file_title_count(path), 10)

    def test_file_title_count_ignores_indented_metadata(self):
        with tempfile.TemporaryDirectory() as tmp:
            path = os.path.join(tmp, "sources.md")
            with open(path, "w") as f:
                f.write(
                    "*   **Resource 0**\n"
                    "    *   **Type:** Guide\n"
                    "    *   **Author/Org:** Example Org\n"
                    "*   **Resource 1**\n"
                    "    *   **Type:** Guide\n"
                    "    *   **Author/Org:** Example Org\n"
                )
            self.assertEqual(compile_mod.file_title_count(path), 2)

    def test_file_title_count_missing_file(self):
        self.assertEqual(compile_mod.file_title_count(os.path.join(tempfile.gettempdir(), "missing.md")), 0)

    def test_write_coverage_flags_thin_domain(self):
        with tempfile.TemporaryDirectory() as tmp:
            project = os.path.join(tmp, "proj")
            for domain in compile_mod.DOMAIN_ORDER:
                dom_dir = os.path.join(project, "books", domain)
                os.makedirs(dom_dir)
                count = 2 if domain == "network-security" else 10
                with open(os.path.join(dom_dir, "sources.md"), "w") as f:
                    f.write("".join(f"**Title:** T {i}\n" for i in range(count)))
            total, weak = compile_mod.write_coverage(project, "2026-01-01T00:00:00Z")
            self.assertEqual(total, 17 * 10 + 2)
            self.assertEqual(weak, ["network-security (2)"])
            report = open(os.path.join(project, "compiled", "coverage.md")).read()
            self.assertIn("Thin/missing domains", report)
            self.assertIn("network-security (2)", report)
            self.assertIn("| network-security | 2 |", report)

    def test_write_coverage_full(self):
        with tempfile.TemporaryDirectory() as tmp:
            project = os.path.join(tmp, "proj")
            for domain in compile_mod.DOMAIN_ORDER:
                dom_dir = os.path.join(project, "books", domain)
                os.makedirs(dom_dir)
                with open(os.path.join(dom_dir, "sources.md"), "w") as f:
                    f.write("".join(f"**Title:** T {i}\n" for i in range(5)))
            total, weak = compile_mod.write_coverage(project, "2026-01-01T00:00:00Z")
            self.assertEqual(total, 90)
            self.assertEqual(weak, [])
            report = open(os.path.join(project, "compiled", "coverage.md")).read()
            self.assertIn("All domains meet the minimum of 5 sources", report)


class CompileReviewTests(unittest.TestCase):
    def test_review_windows_cover_start_middle_end(self):
        windows = compile_mod.review_windows("x" * 20000)
        self.assertEqual(len(windows), 3)
        self.assertEqual(windows, [(1, 0, 2500), (2, 8750, 11250), (3, 17500, 20000)])

    def test_review_windows_small_guide(self):
        self.assertEqual(compile_mod.review_windows("short"), [])

    def test_domain_excerpt_starts_after_sources_heading(self):
        with tempfile.TemporaryDirectory() as tmp:
            path = os.path.join(tmp, "sources.md")
            with open(path, "w") as f:
                f.write("# Header\n\nDescription\nGathered\nSource\n\n## Sources\n\nBODY" + "x" * 2000)
            excerpt = compile_mod.domain_excerpt(path)
            self.assertTrue(excerpt.startswith("BODY"))
            self.assertLessEqual(len(excerpt), 1200)

    def test_run_review_report_windows_and_domains(self):
        with tempfile.TemporaryDirectory() as tmp:
            project = os.path.join(tmp, "proj")
            os.makedirs(os.path.join(project, "books"))
            for domain in compile_mod.DOMAIN_ORDER:
                dom_dir = os.path.join(project, "books", domain)
                os.makedirs(dom_dir)
                with open(os.path.join(dom_dir, "sources.md"), "w") as f:
                    f.write("# Header\n\n## Sources\n\n" + "**Title:** T\n" * 10)
            master = "# Guide\n\n" + ("content " * 3000)
            calls = []

            def fake_chat(api_base, api_key, prompt, timeout=120):
                calls.append((prompt, timeout))
                return "window report" if "Review excerpt" in prompt else "domain report"

            original = compile_mod.chat_completion
            compile_mod.chat_completion = fake_chat
            try:
                note, new_master = compile_mod.run_review(
                    "http://example.test/v1", "key", master, project,
                    os.path.join(project, "compiled", "review-log.md"),
                    "2026-01-01T00:00:00Z", 180,
                    "180 entries; all domains meet the minimum of 5 sources",
                )
            finally:
                compile_mod.chat_completion = original

            self.assertEqual(note, "report saved")
            self.assertIsNone(new_master)
            self.assertEqual(len(calls), 3 + 18)
            self.assertTrue(all(timeout == 25 for _, timeout in calls[3:]))
            log = open(os.path.join(project, "compiled", "review-log.md")).read()
            self.assertEqual(log.count("### Window"), 3)
            self.assertEqual(log.count("### Domain:"), 18)
            self.assertIn("Coverage: 180 entries;", log)

    def test_run_review_rejects_short_rewrite(self):
        with tempfile.TemporaryDirectory() as tmp:
            project = os.path.join(tmp, "proj")
            os.makedirs(os.path.join(project, "books"))
            master = "# Guide\n\n" + ("content " * 100)
            original = compile_mod.chat_completion
            compile_mod.chat_completion = lambda *a, **k: "too short"
            try:
                note, new_master = compile_mod.run_review(
                    "http://example.test/v1", "key", master, project,
                    os.path.join(project, "compiled", "review-log.md"),
                    "2026-01-01T00:00:00Z", 180,
                    "0 entries; thin domains: network-security (0)",
                )
            finally:
                compile_mod.chat_completion = original

            self.assertEqual(note, "rewrite rejected (kept compiled guide)")
            self.assertIsNone(new_master)
            self.assertTrue(os.path.isfile(os.path.join(project, "compiled", "review-log.md")))


class CompileBuildTests(unittest.TestCase):
    def test_build_master_includes_every_domain(self):
        master = compile_mod.build_master("2026-01-01T00:00:00Z", "http://example.test/v1")
        for domain in compile_mod.DOMAIN_ORDER:
            self.assertIn(f"## {domain}\n", master)
        self.assertIn("## Appendix: Source Attribution", master)


if __name__ == "__main__":
    sys.exit(unittest.main(verbosity=2))