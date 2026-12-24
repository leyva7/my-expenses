# my-expenses

Personal expense tracker in a single HTML file. This repository is public: code, docs and interface in English; reply in the language the user last used.

- Never add real transactions, bank exports, personal emails or links to the user's own artifact. All data here is invented and comes from `sample-data/generate.py`; change the script, not the JSON files.
- The app is `app/my-expenses.html`. `docs/index.html` is generated: after changing the app or the sample data, run `python3 tools/build_demo.py`.
- Keep internal names in Spanish (`vResumen`, `resumen`, `gastos.*`). They look like leftovers, but renaming them breaks saved data and links.
- Reuse the functions that define each figure (forecast, normal month, one-off, alerts) instead of recomputing it in a screen. They are listed in `docs/MAINTENANCE.md`; read it before changing the app.
- The figures in `tests/calc.test.js` are pinned. If one changes, find out why before updating it.
- Run the tests for what you changed once, and all of `tests/*.test.js` once at the end. For a style change, also compare with `snap.js` and `snapdiff.js`.
- Publishing to the user's artifact replaces the app they use every day: only when they ask.
- Do what was asked. List other improvements at the end and leave them alone.
