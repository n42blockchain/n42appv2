"""Loopback-only synthetic analytics fixture. No app traffic or persistent data."""
import csv
import json
from collections import Counter
from http.server import BaseHTTPRequestHandler, HTTPServer
from pathlib import Path

CATALOG = Path(__file__).resolve().parents[1] / "docs/plans/analytics/events.csv"
ROUTES = {"/v1/analytics/events": "event_id", "/v1/analytics/quality": "batch_id"}
LATENCY = ("lt250ms", "lt1s", "lt3s", "lt10s", "lt30s", "longer")
RESULTS = {
    "event_id": ("success", "failed", "rejected", "cancelled", "unknown", "pending"),
    "batch_id": ("success", "failed", "empty", "timeout", "unknown"),
}


class Fixture(HTTPServer):
    def __init__(self, port):
        with CATALOG.open(encoding="utf-8", newline="") as stream:
            self.routes = {
                row["event"]: "batch_id" if row["kind"] == "aggregate" else "event_id"
                for row in csv.DictReader(stream)
                if row["kind"] != "view"
            }
        self.counts = Counter()
        self.seen = set()
        super().__init__(("127.0.0.1", port), Handler)

    def accept(self, key, row):
        fields = {key, "event", "outcome", "duration_bucket"}
        if key == "batch_id":
            fields.add("count")
        if not isinstance(row, dict) or row.keys() != fields:
            return "invalid"
        sample_id = row[key]
        count = row.get("count", 1)
        event, outcome, latency = row["event"], row["outcome"], row["duration_bucket"]
        if (type(sample_id) is not int or not 0 <= sample_id < 100_000
                or type(count) is not int or (key == "batch_id" and not 5 <= count <= 100)
                or not isinstance(event, str) or self.routes.get(event) != key
                or not isinstance(outcome, str) or latency not in LATENCY):
            return "invalid"
        allowed = RESULTS[key]
        if key == "batch_id":
            if not event.startswith("chat_"):
                allowed += ("cancelled", "pending", "rejected")
            elif event not in {"chat_login", "chat_restore", "chat_sync",
                               "chat_send", "chat_open", "chat_gap"}:
                allowed += ("cancelled",)
        elif event == "asset_refresh":
            allowed += ("empty", "partial")
        elif event == "market_search":
            allowed += ("empty",)
        if outcome not in allowed:
            return "invalid"
        if (key, sample_id) in self.seen:
            return "duplicate"
        self.seen.add((key, sample_id))
        self.counts[event, outcome, latency] += count
        return "accepted"


class Handler(BaseHTTPRequestHandler):
    def log_message(self, *args):
        pass  # Never log request data or client addresses.

    def _reply(self, status, body=None):
        raw = json.dumps(body).encode()
        self.send_response(status)
        self.send_header("Content-Type", "application/json")
        self.send_header("Content-Length", str(len(raw)))
        self.end_headers()
        self.wfile.write(raw)

    def do_POST(self):
        key = ROUTES.get(self.path)
        if not key:
            return self._reply(404)
        if self.headers.get_content_type() != "application/json":
            return self._reply(415)
        self.connection.settimeout(5)
        try:
            size = int(self.headers.get("Content-Length", "0"))
            if not 0 < size <= 32768:
                return self._reply(413)
            rows = json.loads(self.rfile.read(size))
        except (ValueError, RecursionError, TimeoutError):
            return self._reply(400)
        if not isinstance(rows, list) or not 1 <= len(rows) <= 20:
            return self._reply(400)
        self._reply(200, [self.server.accept(key, row) for row in rows])


def make_server():
    return Fixture(0)
