---
name: md2pdf
description: Convert a Markdown file to PDF with one shell command, at minimal token cost. Use when the user asks to export, convert or print a Markdown (.md) file as a PDF. Handles tables, code blocks and images with relative paths. Prefer it over convert-md-to-pdf unless the file has Mermaid diagrams.
---

# md2pdf

Run the script in this skill's folder on the Markdown file:

```bash
bash <this-skill-folder>/scripts/md2pdf.sh path/to/file.md
```

The PDF goes next to the input file, with the same name. The script prints its path.

## Keep the token cost low

- Do not read the Markdown file before the conversion.
- Do not read or render the PDF after it. Report the printed path in one line.
- For several files, run the script once per file in one shell command.
- Read the file only if the user says the PDF looks wrong.

## Limits

- Mermaid diagrams stay as code blocks. Use `convert-md-to-pdf` for those.
- The script needs `python3` with the `markdown` package, and `weasyprint`.
  If either is missing, install them with `pip install --user markdown weasyprint`.
