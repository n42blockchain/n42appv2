"""Check event references against the actual Flutter checkout. No device data."""
import csv
import json
import re
from collections import defaultdict
from pathlib import Path
from urllib.parse import urljoin, urlparse
from urllib.request import url2pathname

CATALOG = Path("docs/plans/analytics/events.csv")


def chat_source():
    config = Path(".dart_tool/package_config.json").resolve()
    packages = json.loads(config.read_text(encoding="utf-8"))["packages"]
    uri = next(p["rootUri"] for p in packages if p["name"] == "n42_chat")
    location = urlparse(urljoin(config.as_uri(), uri))
    if location.scheme != "file":
        raise ValueError("Flutter must resolve n42_chat to a local checkout")
    return Path(url2pathname(location.path)) / "lib"


def references(wallet, chat):
    sites = defaultdict(set)
    for root, label, token, prefix in [(wallet, "wallet", "ProductMetric", ""),
                                       (chat, "n42_chat", "ChatMetric", "chat_")]:
        pattern = re.compile(r"\b" + token + r"\.([a-z][a-zA-Z0-9]*)")
        for path in sorted(root.rglob("*.dart")):
            if path.name in {"local_analytics.dart", "chat_quality.dart"}:
                continue
            code = path.read_text(encoding="utf-8")
            if token not in code and "Surface." not in code:
                continue
            for number, line in enumerate(code.splitlines(), 1):
                line = line.partition("//")[0]
                site = f"{label}/lib/{path.relative_to(root).as_posix()}:{number}"
                for key in pattern.findall(line):
                    if key != "values":
                        name = re.sub("[A-Z]", lambda m: "_" + m[0].lower(), key)
                        sites[prefix + name].add(site)
                if label == "wallet" and re.search(r"\bSurface\.(wallet|market)\b", line):
                    sites["surface_view"].add(site)
    return sites


if __name__ == "__main__":
    sites = references(Path("lib"), chat_source())
    with CATALOG.open(encoding="utf-8", newline="") as stream:
        names = {row["event"] for row in csv.DictReader(stream)}
    if set(sites) != names:
        raise ValueError(f"Review metric references: {sorted(set(sites) ^ names)}")
    for event in sorted(names):
        print(event, ", ".join(sorted(sites.get(event, ()))))
    print(f"{len(names)} definitions, {len(sites)} with source references. "
          "Static references do not prove runtime delivery.")
