# App screenshots

These are web-optimized copies of real iPhone screens. The site reads these files by name:

- `01-dashboard.webp`
- `02-ai-report.webp`
- `03-sessions.webp`
- `04-session.webp`
- `05-analytics.webp`
- `06-budgets.webp`
- `07-planner.webp`
- `09-profile.webp`

To replace them later:

1. Put new PNG or JPEG captures in `assets/screens/source/`, using the same base names (`01-dashboard.png`, `02-ai-report.png`, and so on).
2. From the repo root, run `scripts/optimize-screenshots.sh`.

The script writes 780px-wide WebP files over the names above. Keep those filenames. After replacing the files, bump the `?v=` query string on the screenshot URLs in `index.html` so browsers fetch the new images.
