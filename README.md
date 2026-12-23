# janetpaul.com

Version 1: the home page (`/`) and the notebook, "Ideas I've borrowed" (`/notebook`). Built with Astro as a static site, with no client framework. The only script on the site runs the notebook tabs.

## Run it

```sh
npm install
npm run dev       # live-reloading dev server at http://localhost:4321
npm run build     # static site in dist/
npm run preview   # serve dist/ locally
```

## Where things are

| What | File |
| --- | --- |
| Home page | `src/pages/index.astro` |
| Notebook page and tabs | `src/pages/notebook.astro` |
| **Notebook ideas (edit here)** | `src/data/notebook.json` |
| Shared styles, font, notebook card | `src/styles/global.css` |
| Page `<head>` (title, description) | `src/layouts/Base.astro` |
| Photos (resized to AVIF/WebP at build) | `src/assets/` |
| Font (Allo, subset) | `public/fonts/allo-subset.woff2` |

### Editing the notebook

Each idea in `src/data/notebook.json` is one object:

```json
{
  "area": "Positioning",
  "channel": "",
  "idea": "Know your real competitor",
  "whatItMeans": "…",
  "learntFrom": "*Obviously Awesome* (April Dunford)",
  "howIUsedIt": "…"
}
```

- Leave `whatItMeans` or `channel` as `""` to hide them on the card.
- Wrap book titles in `*asterisks*` to show them in italics.
- The tab counts update on their own. `areas` sets the tab order and colours.

### Font

Allo (SIL OFL) comes from the `allo-font` npm package. The full variable font is 947 KB, so `scripts/subset-font.sh` cuts it to 179 KB. It keeps the characters the site uses, the `ss03` open figures, and all three axes, narrowed to weight 400–800 and roundness 50–100. Re-run the script only if you add new characters (another language, a new symbol) or need a weight outside 400–800. The script needs `pip install fonttools brotli`.

## Deploying

Not deployed yet. `npm run build` produces a plain static folder (`dist/`) that any static host can serve.
