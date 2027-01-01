"""Update the tap from the latest complete stable Irkki release."""

from datetime import date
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


def point_otr_cask_at_desktop(version):
    """After 0.5.0 the one desktop download has OTR. The -otr cask keeps its name,
    because Homebrew trusts casks by name and a rename would strand its users."""
    path = ROOT / "Casks" / "irkki-desktop-otr.rb"
    text = path.read_text()
    if "deprecate!" in text:
        return
    for old, new in (
        ("irkki-desktop-otr_#{version}_", "irkki-desktop_#{version}_"),
        ('desc "Desktop IRC client with OTR and Signal support"', 'desc "Desktop IRC client with OTR support"'),
        ('  conflicts_with cask: "irkki-desktop"\n',
         f'  deprecate! date: "{date.today().isoformat()}", because: "is now part of irkki-desktop"\n\n'
         '  conflicts_with cask: "irkki-desktop"\n'),
        # Homebrew's own replacement hint doesn't work here, so spell it out.
        ('  app "Irkki.app"\n',
         '  app "Irkki.app"\n\n'
         '  caveats <<~EOS\n'
         '    This is the same app as irkki-desktop. To switch:\n'
         '      brew uninstall --cask irkki-desktop-otr\n'
         '      brew install --cask rnocx/irkki/irkki-desktop\n'
         '  EOS\n'),
    ):
        if text.count(old) != 1:
            raise ValueError(f"Missing or ambiguous line in {path}: {old.strip()}")
        text = text.replace(old, new)
    path.write_text(text)
    print(f"{path.name} now installs irkki-desktop")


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
    merged = numeric(version) > (0, 5, 0)
    assets = {asset["name"]: asset["digest"] for asset in release["assets"]}
    digests = {}
    for name in ("irkki-desktop", "irkki-desktop-otr"):
        dmg = f"{'irkki-desktop' if merged else name}_{version}_macos-universal.dmg"
        digest = assets[dmg]
        if not digest or not digest.startswith("sha256:"):
            raise ValueError(f"Missing GitHub digest for {dmg}")
        digests[name] = digest[7:]
    if merged:
        point_otr_cask_at_desktop(version)
    for name, digest in digests.items():
        update(ROOT / "Casks" / f"{name}.rb", version, digest)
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
