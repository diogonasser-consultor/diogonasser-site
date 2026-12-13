# diogonasser.pt

Static website for Diogo Nasser, consultor imobiliário em Lisboa.

## Deploy

Deployed on Cloudflare Pages, connected to this repo's `main` branch.

- Framework preset: None
- Build command: none (leave empty)
- Build output directory: `/` (repo root)

Every push to `main` redeploys the site.

## Pages

| URL | File |
| --- | --- |
| `/` | `index.html` |
| `/equipa` | `equipa.html` |
| `/testemunhos` | `testemunhos.html` |
| `/avaliacao` | `avaliacao.html` |
| `/simulador-imt` | `simulador-imt.html` |

Cloudflare Pages serves `equipa.html` at `/equipa` automatically. `_redirects` sends `*.html` to the clean URL. `404.html` is a real not-found page (HTTP 404 on Cloudflare Pages) and does not redirect to the home page. `sitemap.xml` is referenced from `robots.txt`.

## Local preview

```sh
python3 -m http.server 8000
```

Then open http://localhost:8000/. Clean URLs such as `/equipa` need Cloudflare Pages (or `npx wrangler pages dev .`); with the Python server use `/equipa.html`.

## Structure

- `assets/` compiled JS and CSS
- `media/images`, `media/social`, `media/instagram` images, icons and videos
