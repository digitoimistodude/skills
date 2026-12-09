---
name: dude-pdf
description: Make a PDF in Dude's brand (Digitoimisto Dude Oy) - a guide, memo, brochure, report or summary as A4 landscape pages with the aurora cover, Inter and the Dude palette. Use when the user asks for a Dude-branded PDF or document, or for "a PDF like docgen makes". Needs no docgen account and no MCP server.
---

# Dude PDF

Dude's documents share one design system. Its public kit is at
`https://docgen.dude.fi/brand/`: one stylesheet, the logo, icons, a sample
document and the brand guide. This skill writes HTML against that kit and
prints it to PDF with headless Chrome.

## Steps

1. **Fetch the kit** into the working folder:

   ```bash
   bash <skill-dir>/scripts/fetch-kit.sh ./dude-doc
   ```

   It downloads `dude-brand.css`, `template.html`, `BRAND.md`, the logo and
   the icons into `./dude-doc`.

2. **Read `./dude-doc/BRAND.md` in full.** It holds the colours, type, page
   types, components and the writing rules. Follow it over anything here.

3. **Write the document** as `./dude-doc/<name>.html`, starting from a copy of
   `template.html`. Keep `<link rel="stylesheet" href="dude-brand.css">`.
   - One `<section class="page ...">` is one A4 landscape page. A page never
     grows: content that does not fit is cut off at the bottom.
   - First page is the cover, the last is an `a-divider` closing page.
   - Copy markup from `template.html`. Never invent class names: an unknown
     class has no style.
   - The logo is the inline SVG in the template's `wordmark` spans. Icons are
     the SVGs in `icons/`, pasted inline.

4. **Render**:

   ```bash
   bash <skill-dir>/scripts/render.sh ./dude-doc/<name>.html
   ```

   It writes `<name>.pdf` next to the HTML and prints the page count.

5. **Check every page.** Rasterise and look at each one:

   ```bash
   pdftoppm -r 50 -png ./dude-doc/<name>.pdf ./dude-doc/page
   ```

   The page count must equal the number of sections. A page whose last lines
   are missing is too full: split it into two pages. Never shrink the font.

6. **Open the PDF** for the user (`open` on macOS, `xdg-open` on Linux).

## Rules

- The kit carries the look only. Never add prices, client names, client logos
  or staff photos to a document unless the user supplied them for that
  document.
- Never invent a fact, a number, a name or a quote.
- Finnish documents follow the Finnish rules in `BRAND.md` and the
  `dude-writing` skill.
