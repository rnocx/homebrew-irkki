"""Update the tap from the latest complete stable Irkki release."""

import hashlib
import json
from pathlib import Path
import re
import subprocess
import tempfile

REPO = "rnocx/irkki"
VERSION = r"[0-9]+\.[0-9]+\.[0-9]+"
ROOT = Path(__file__).resolve().parents[1]


def numeric(version):
    return tuple(map(int, version.split(".")))


def update(path, version, digest):
    text = path.read_text()
    if path.parent.name == "Formula":
        pattern = rf"/refs/tags/v({VERSION})\.tar\.gz"
    else:
        pattern = rf'  version "({VERSION})"'
    old, = re.findall(pattern, text)
    if numeric(old) >= numeric(version):
        return
    if not re.fullmatch("[0-9a-f]{64}", digest):
        raise ValueError(f"Invalid digest for {path.name}")
    match = re.search(pattern, text)
    text = text[:match.start(1)] + version + text[match.end(1):]
    text, count = re.subn(r'  sha256 "[0-9a-f]{64}"', f'  sha256 "{digest}"', text)
    if count != 1:
        raise ValueError(f"Missing or ambiguous checksum in {path}")
    # Irkki moved from MIT to GPL-3.0 after 0.5.0.
    if path.parent.name == "Formula" and numeric(version) > (0, 5, 0):
        text = text.replace('license "MIT"', 'license "GPL-3.0-only"')
    path.write_text(text)
    print(f"{path.name} {old} -> {version}")


def main():
    release = json.loads(subprocess.check_output([
        "gh", "release", "view", "--repo", REPO,
        "--json", "tagName,isDraft,isPrerelease,assets",
    ]))
    tag = release["tagName"]
    if release["isDraft"] or release["isPrerelease"] or not re.fullmatch("v" + VERSION, tag):
        raise ValueError("Expected a stable vX.Y.Z release")
    version = tag[1:]
    formulae = [ROOT / "Formula" / f"{name}.rb" for name in ("irkki", "irkki-noweb")]
    casks = [ROOT / "Casks" / f"{name}.rb" for name in ("irkki-desktop", "irkki-desktop-otr")]
    assets = {asset["name"]: asset["digest"] for asset in release["assets"]}
    for path in casks:
        name = f"{path.stem}_{version}_macos-universal.dmg"
        digest = assets[name]
        if not digest or not digest.startswith("sha256:"):
            raise ValueError(f"Missing GitHub digest for {name}")
        update(path, version, digest[7:])
    if all(numeric(re.search(rf"/refs/tags/v({VERSION})", f.read_text())[1]) >= numeric(version)
           for f in formulae):
        return
    with tempfile.TemporaryFile() as archive:
        subprocess.run(["curl", "--fail", "--silent", "--show-error", "--location",
                        "--proto", "=https", "--retry", "3",
                        f"https://github.com/{REPO}/archive/refs/tags/{tag}.tar.gz"],
                       stdout=archive, check=True)
        archive.seek(0)
        digest = hashlib.file_digest(archive, "sha256").hexdigest()
    for path in formulae:
        update(path, version, digest)


if __name__ == "__main__":
    main()
