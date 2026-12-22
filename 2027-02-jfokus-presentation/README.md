# Presentation — Drop the beat

Reveal.js deck for JFokus 2027. Slide sources live in `slides/act-*/`,
the outline in `slides/00-outline.md`.

## Prerequisites

- Node 24: `export PATH=/opt/homebrew/opt/node@24/bin:$PATH`
- Google Chrome (used by mermaid-cli and decktape; `.npmrc` skips Puppeteer's own Chrome download)

## Commands

```bash
npm install
npm run present        # full build + serve at http://localhost:8000
npm run build:slides   # rebuild reveal/slides.md only
npm run render:diagrams# re-render changed Mermaid diagrams (diagrams/ → diagram-assets/)
npm run export:pdf     # full build + PDF export (starts the server when needed)
```

Generated files (`reveal/slides.md`, `reveal/vendor/`, `reveal/diagram-*`, `*.pdf`) are not committed.
