# Utility Accountability — Landing Page

Static marketing site for [Utility Accountability](https://utilityaccountability.org), a public-interest research project aggregating residential utility bill data with weather and housing context to surface anomalies in public utilities.

The actual data collection platform lives at [portal.utilityaccountability.org](https://portal.utilityaccountability.org).

## Stack

Plain HTML, CSS, and JavaScript. No build step, no dependencies.

## Structure

```
.
├── index.html    # Page markup and content
├── styles.css    # All styles
├── script.js     # Mobile nav toggle + footer year
└── README.md
```

## Local preview

Open `index.html` directly in a browser, or serve the directory with any static server:

```sh
python3 -m http.server 8000
# then visit http://localhost:8000
```

## Editing content

All copy lives in `index.html`. Sections are clearly labeled with anchor IDs (`#what-we-collect`, `#why-it-matters`, `#participate`, `#about`).

## Editing styles

`styles.css` uses CSS custom properties defined in `:root` for colors, spacing, and typography. Adjust the palette there to re-theme the site globally.

## Deployment

Any static host works — GitHub Pages, Netlify, Vercel, Cloudflare Pages, S3, etc. Upload the three files.

## License

TBD
