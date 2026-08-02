# CI / deploy workflows

These two workflows live here rather than in `.github/workflows/` because the
token used to push this repo lacks the `workflow` OAuth scope. To enable them,
copy each file into `.github/workflows/` via the GitHub web editor (Add file →
Create new file), which is permitted without that scope.

- **ci.yml** — runs `flutter analyze` and `flutter test` on every push and PR.
- **deploy-pages.yml** — builds Flutter web and publishes it to GitHub Pages
  (Actions-based). Not required if Pages is served from the `gh-pages` branch,
  which is how the current live demo is deployed.
