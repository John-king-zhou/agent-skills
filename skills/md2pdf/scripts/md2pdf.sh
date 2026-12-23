#!/usr/bin/env bash
# Convert a Markdown file to a PDF in the same folder.
# Usage: md2pdf.sh path/to/file.md   ->   path/to/file.pdf
# Needs: python3 with the `markdown` package, and `weasyprint`.
set -euo pipefail

in="$(realpath "$1")"
out="${in%.*}.pdf"

python3 - "$in" <<'PY' | weasyprint -u "$(dirname "$in")/" - "$out"
import sys, markdown
body = markdown.markdown(open(sys.argv[1], encoding="utf-8").read(),
                         extensions=["tables", "fenced_code"])
print("""<!DOCTYPE html><html><head><meta charset="utf-8"><style>
@page { margin: 2cm }
body { font-family: sans-serif; font-size: 10.5pt; line-height: 1.4 }
table { border-collapse: collapse; margin: 0.6em 0 }
th, td { border: 1px solid #999; padding: 3px 6px; text-align: left }
pre, code { background: #f4f4f4; font-size: 9pt }
pre { padding: 6px; white-space: pre-wrap }
img { max-width: 100% }
</style></head><body>""" + body + "</body></html>")
PY

echo "$out"
