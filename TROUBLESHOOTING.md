# Troubleshooting

## `slides-grab` Not Found

Install the runtime:

```bash
npm install -g slides-grab
```

Then verify:

```bash
slides-grab --version
slides-grab list-styles
```

## `bananatape` Not Found

Install the runtime:

```bash
npm install -g bananatape
```

Then verify:

```bash
bananatape --help
```

## Playwright / Chromium Missing

Install Chromium for Playwright:

```bash
npx playwright install chromium
```

## Codex Auth Missing

Some image workflows can use local Codex auth. Check:

```bash
test -f ~/.codex/auth.json
```

If missing, sign in through Codex CLI. Do not edit `~/.codex/auth.json` by hand.

## PPTX Looks Less Accurate Than HTML/PDF

Treat PPTX as experimental / unstable. Use HTML, PDF, and PNG as primary
high-fidelity outputs. Use PPTX only when manual cleanup is acceptable.

## PNG Export Fails

First verify validation:

```bash
slides-grab validate --slides-dir decks/my-deck
```

Then retry:

```bash
slides-grab png --slides-dir decks/my-deck --resolution 2160p
```

If your installed `slides-grab` package has a PNG packaging issue, reinstall or
upgrade `slides-grab`, then run `bash scripts/check-runtime.sh`.

## Secrets

Never commit API keys, `.env` files, or `~/.codex/auth.json`.

