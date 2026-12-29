"""Hermetic integration tests for loop/gather-books.sh using a fake FreeLLMAPI.

The fake server returns scripted payloads: bold-titled lists (no **Title:**
marker), marker lists, and thin lists. Cases verify acceptance, atomic writes,
placeholder generation, and non-destructive failure with an existing valid file.
"""

import json
import os
import shutil
import subprocess
import tempfile
import threading
import unittest
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path

REPO = Path(__file__).resolve().parents[1]

ALT_ITEMS = "\n".join(
    f"*   **Secure Systems {i}**\n"
    "    *   **Type:** Reference\n"
    "    *   **Author/Org:** Example Org\n"
    f"    *   **URL:** https://example.com/books/{i}\n"
    f"    *   **Description:** Reference resource {i} on cybersecurity\n"
    for i in range(1, 11)
)

MARKER_ITEMS = "\n".join(f"**Title:** Marker Source {i}" for i in range(1, 11))

THIN_ITEMS = "\n".join(f"**Title:** Thin Source {i}" for i in range(1, 4))


class FakeAPI:
    """Minimal OpenAI-compatible /chat/completions server on an ephemeral port."""

    def __init__(self, content):
        self.content = content
        self.server = ThreadingHTTPServer(("127.0.0.1", 0), self._handler())
        self.port = self.server.server_address[1]
        self.thread = threading.Thread(target=self.server.serve_forever, daemon=True)
        self.thread.start()

    def _handler(self):
        content = self.content

        class Handler(BaseHTTPRequestHandler):
            def do_POST(self):
                length = int(self.headers.get("Content-Length", 0))
                self.rfile.read(length)
                body = json.dumps(
                    {
                        "id": "fake",
                        "object": "chat.completion",
                        "model": "auto",
                        "choices": [
                            {"index": 0, "message": {"role": "assistant", "content": content}}
                        ],
                    }
                ).encode()
                self.send_response(200)
                self.send_header("Content-Type", "application/json")
                self.send_header("Content-Length", str(len(body)))
                self.end_headers()
                self.wfile.write(body)

            def log_message(self, *args):
                pass

        return Handler

    @property
    def base_url(self):
        return f"http://127.0.0.1:{self.port}/v1"

    def stop(self):
        self.server.shutdown()
        self.server.server_close()


class GathererIntegrationTests(unittest.TestCase):
    def run_gather(self, content, existing=None):
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        root = Path(tmp.name)
        (root / "loop").mkdir()
        (root / "books" / "network-security").mkdir(parents=True)
        shutil.copy(REPO / "loop/gather-books.sh", root / "loop/gather-books.sh")
        shutil.copy(REPO / "loop/lib.sh", root / "loop/lib.sh")
        if existing is not None:
            (root / "books/network-security/sources.md").write_text(existing)

        api = FakeAPI(content)
        self.addCleanup(api.stop)
        (root / "loop/freellmapi.env").write_text(
            f"FREELLM_API_KEY=dummy-key\nFREELLM_API_BASE_URL={api.base_url}\n"
        )

        env = os.environ.copy()
        env["GATHER_MAX_RETRIES"] = "2"
        env["GATHER_RETRY_DELAY"] = "0"
        result = subprocess.run(
            ["bash", str(root / "loop/gather-books.sh"), "--domain", "network-security"],
            capture_output=True,
            text=True,
            env=env,
            timeout=60,
        )
        return result, root

    def test_accepts_bold_title_format(self):
        result, root = self.run_gather(ALT_ITEMS)
        self.assertEqual(result.returncode, 0, result.stderr)
        path = root / "books/network-security/sources.md"
        content = path.read_text()
        self.assertNotIn("Gathering failed", content)
        self.assertEqual(content.count("**Secure Systems"), 10)
        self.assertEqual(path.stat().st_mode & 0o777, 0o644)
        self.assertEqual(list(root.glob("books/network-security/sources.md.*")), [])

    def test_accepts_title_marker_format(self):
        result, root = self.run_gather(MARKER_ITEMS)
        self.assertEqual(result.returncode, 0, result.stderr)
        content = (root / "books/network-security/sources.md").read_text()
        self.assertNotIn("Gathering failed", content)
        self.assertEqual(content.count("**Title:**"), 10)

    def test_thin_output_writes_placeholder_without_existing_file(self):
        result, root = self.run_gather(THIN_ITEMS)
        self.assertEqual(result.returncode, 0, result.stderr)
        content = (root / "books/network-security/sources.md").read_text()
        self.assertIn("Gathering failed", content)
        self.assertIn("All 2 attempts failed", result.stdout)
        self.assertEqual(list(root.glob("books/network-security/sources.md.*")), [])

    def test_thin_output_keeps_existing_valid_file(self):
        existing = (
            "# Cybersecurity Book Sources — network-security\n\n"
            "**Title:** Existing One\n"
            "**Title:** Existing Two\n"
            "**Title:** Existing Three\n"
            "**Title:** Existing Four\n"
            "**Title:** Existing Five\n"
            "SENTINEL-KEEP\n"
        )
        result, root = self.run_gather(THIN_ITEMS, existing=existing)
        self.assertEqual(result.returncode, 0, result.stderr)
        content = (root / "books/network-security/sources.md").read_text()
        self.assertEqual(content, existing)
        self.assertIn("Keeping existing valid sources", result.stdout)
        self.assertEqual(list(root.glob("books/network-security/sources.md.*")), [])