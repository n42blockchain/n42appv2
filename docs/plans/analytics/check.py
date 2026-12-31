"""Validate the proposed tracking catalog without an SDK or a network."""
import csv
import re
from pathlib import Path


def check(rows):
    names = set()
    for line, row in enumerate(rows, 2):
        def require(ok, reason):
            if not ok:
                raise ValueError(f"events.csv line {line}: {reason}")

        require(None not in row and all(v and v.strip() for v in row.values()), "invalid columns")
        name = row["event"]
        require(re.fullmatch(r"[a-z][a-z0-9_]{0,39}", name), "invalid event name")
        require(not name.startswith(("firebase_", "google_", "ga_")), "reserved prefix")
        require(name not in names, "duplicate event")
        names.add(name)
        require(row["phase"] in {"P0", "P1", "P2"}, "invalid phase")
        require(row["owner"] in {"App", "Wallet", "Payments", "Chat", "Growth"}, "unknown owner")
        kind = row["kind"]
        require({"flow": "path", "aggregate": "quality", "view": "reach"}.get(kind)
                == row["purpose"], "inconsistent purpose")
        if row["owner"] == "Chat" or row["candidate_source"].startswith("n42_chat"):
            require(kind == "aggregate" and name.startswith("chat_"), "Chat must be aggregate only")
        if name.startswith("chat_"):
            require(row["owner"] == "Chat", "Chat owner required")
    if not names:
        raise ValueError("empty catalog")
    return len(names)


if __name__ == "__main__":
    with Path(__file__).with_name("events.csv").open(encoding="utf-8", newline="") as file:
        catalog = csv.DictReader(file)
        if catalog.fieldnames != "phase owner candidate_source event kind begin end purpose".split():
            raise ValueError("invalid catalog header")
        print(f"{check(catalog)} events checked")
