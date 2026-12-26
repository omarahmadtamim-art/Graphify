"""Offline checks: python3 -m unittest discover -s .claude/skills/youtube-to-agent/scripts"""
import json
import os
import unittest
from unittest import mock

import gemini_read as g

ID = "9hE5-98ZeCg"
WATCH = f"https://www.youtube.com/watch?v={ID}"


class GeminiReadTest(unittest.TestCase):
    def test_accepts_youtube_links_and_drops_tracking(self):
        for url in (
            f"https://youtu.be/{ID}?si=tracking",
            f"https://www.youtube.com/watch?app=desktop&v={ID}&t=30s",
            f"https://youtube.com/shorts/{ID}",
            f"https://m.youtube.com/live/{ID}?feature=share",
        ):
            self.assertEqual(g.canonical_url(url), WATCH)

    def test_rejects_everything_else(self):
        for url in (
            "https://vimeo.com/1234",
            f"https://evil.example/?u=https://youtu.be/{ID}",
            f"https://youtube.com.evil.example/watch?v={ID}",
            "https://www.youtube.com/@channel",
            f"https://youtu.be/{ID}extra",
        ):
            with self.assertRaises(ValueError):
                g.canonical_url(url)

    def test_request_sends_key_in_header_only(self):
        with mock.patch.dict(os.environ, {"GEMINI_API_KEY": "test-key"}):
            request = g.build_request(WATCH)
        self.assertEqual(request.get_header("X-goog-api-key"), "test-key")
        self.assertNotIn("test-key", request.full_url + request.data.decode())
        self.assertEqual(json.loads(request.data)["input"][1]["uri"], WATCH)

    def test_reads_only_model_output(self):
        payload = {"steps": [
            {"type": "thought", "content": [{"type": "text", "text": "ignore me"}]},
            {"type": "model_output", "content": [{"type": "text", "text": '{"claims": []}'}]},
        ]}
        self.assertEqual(g.parse_response(payload), {"claims": []})

    def test_empty_answer_is_an_error(self):
        with self.assertRaises(ValueError):
            g.parse_response({"status": "failed", "steps": []})


if __name__ == "__main__":
    unittest.main()
