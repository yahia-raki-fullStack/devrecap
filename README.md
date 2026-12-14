# DevRecap 2026: your GitHub year, replayed

Type any GitHub username and get an animated, story-style recap of your coding year:

- **Repos and years on GitHub**, with animated counters
- **Top languages**, weighted toward what you pushed this year
- **Flagship repo**, your most-starred project
- **Coding clock**, a 24-hour radial chart of when you're active
- **Developer persona**: Night Owl, Early Bird, Weekend Hacker, Polyglot, Launcher…
- **Shareable card**, a 1200×630 PNG drawn on canvas, sized for LinkedIn and X

Share a link straight to anyone's recap with `?u=username`.

## Tech

- Zero dependencies and no build step: one `index.html` with vanilla JS and Canvas 2D
- Public GitHub REST API (`/users`, `/repos`, `/events`), called from the browser with no backend or keys
- Story player with progress bars, tap and keyboard navigation, and pause
- Respects `prefers-reduced-motion`
- Containerised with Docker: nginx on Alpine, a health check, a read-only filesystem, gzip, and security headers including a strict Content-Security-Policy

## Run with Docker

```bash
docker compose up -d --build
# open http://localhost:8080
```

Or without Compose:

```bash
docker build -t devrecap .
docker run -d -p 8080:8080 --name devrecap devrecap
```

The container exposes `/healthz` for health checks. It runs with a read-only root filesystem, and nginx only gets small temporary folders for its cache and pid file.

## Run locally without Docker

```bash
python -m http.server 8000
# open http://localhost:8000
```

## Deploy (GitHub Pages)

1. Create a public repo named `devrecap` and push this folder to it.
2. Go to **Settings → Pages → Deploy from branch → main / root**.
3. Your app is live at `https://<your-username>.github.io/devrecap/`.

## Limits

GitHub's unauthenticated API allows 60 requests per hour per visitor IP. Each recap uses 3, so every visitor gets about 20 lookups an hour.
