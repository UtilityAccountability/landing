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
├── robots.txt    # Crawler rules + sitemap pointer
├── sitemap.xml   # Section URLs for search engines
├── llms.txt      # Site summary for LLM crawlers
├── CNAME         # Custom domain for GitHub Pages
├── .nojekyll     # Disable Jekyll processing on Pages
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

Hosted on GitHub Pages, served directly from the `main` branch at the repository root. There is no build step and no deploy script — pushing to `main` publishes the site:

```sh
git push
```

The build usually goes live within a minute. Check status under the repo's **Actions** tab (`pages-build-deployment`).

`CNAME` pins the custom domain to `utilityaccountability.org`; leave it in place, since removing it resets the domain to the default `*.github.io` address.

### DNS

The apex domain points at GitHub's Pages servers, and `www` is a CNAME that GitHub redirects to the apex:

| Type  | Name  | Value                             |
| ----- | ----- | --------------------------------- |
| A     | `@`   | `185.199.108.153`                 |
| A     | `@`   | `185.199.109.153`                 |
| A     | `@`   | `185.199.110.153`                 |
| A     | `@`   | `185.199.111.153`                 |
| CNAME | `www` | `UtilityAccountability.github.io` |

## License

TBD
