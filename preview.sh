#!/usr/bin/env bash
#
# Build a version of the site you can open by double-clicking, with no server.
#
# The normal `hugo` build is meant to be served over http:// from
# https://leem.icmab.es/ and does not work from a file:// address. This script
# builds into preview/ instead, using relative paths and .html file names, then
# rewrites every remaining directory-style link to point at a real file.
#
# Usage:  ./preview.sh
# Then open preview/index.html in a browser.

set -euo pipefail
cd "$(dirname "$0")"

OUT=preview

rm -rf "$OUT"
HUGO_UGLYURLS=true HUGO_RELATIVEURLS=true hugo --destination "$OUT" --baseURL "/" --quiet

python3 - "$OUT" <<'PY'
import pathlib, re, sys

out = pathlib.Path(sys.argv[1]).resolve()
pattern = re.compile(r'''(href|src)=(["'])([^"'>]*?/)\2''')
url_pattern = re.compile(r'''url\((["']?)(/[^)"']*)\1\)''')
changed = 0

for page in out.rglob("*.html"):
    text = page.read_text(encoding="utf-8")

    def fix(m):
        global changed
        attr, quote, url = m.group(1), m.group(2), m.group(3)
        # Leave absolute URLs, protocol-relative URLs and anchors alone.
        if "://" in url or url.startswith(("//", "#", "mailto:", "data:")):
            return m.group(0)
        base = (page.parent / url).resolve()
        # A section directory keeps its index.html; a single page became X.html.
        if (base / "index.html").is_file():
            target = url + "index.html"
        elif base.with_suffix(".html").is_file():
            target = url.rstrip("/") + ".html"
        else:
            return m.group(0)
        changed += 1
        return f'{attr}={quote}{target}{quote}'

    fixed = pattern.sub(fix, text)

    # Hugo's relative-URL rewriting only covers href/src attributes, so
    # root-relative paths inside inline style="background:url(/images/...)"
    # survive and would break from file://. Make those relative too.
    depth = len(page.relative_to(out).parts) - 1
    prefix = "../" * depth if depth else "./"
    def fix_url(m):
        global changed
        quote, path = m.group(1), m.group(2)
        if not (out / path.lstrip("/")).is_file():
            return m.group(0)
        changed += 1
        return f"url({quote}{prefix}{path.lstrip('/')}{quote})"
    fixed = url_pattern.sub(fix_url, fixed)

    if fixed != text:
        page.write_text(fixed, encoding="utf-8")

print(f"rewrote {changed} links and asset paths")
PY

echo
echo "Done. Open this file in your browser:"
echo "  $(pwd)/$OUT/index.html"
