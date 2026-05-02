# Usage

Use `visualization-stack` as the default router for visual work.

## Slide Decks

Use `slides-grab` for decks.

Recommended flow:

1. Pick a style with `slides-grab list-styles`.
2. Plan the outline and get approval.
3. Generate `slide-*.html` under `decks/<name>/`.
4. Run validation.
5. Export PDF/PNG first.

```bash
slides-grab list-styles
slides-grab validate --slides-dir decks/my-deck
slides-grab pdf --slides-dir decks/my-deck --output decks/my-deck.pdf
slides-grab png --slides-dir decks/my-deck --output-dir decks/my-deck/out-png --resolution 2160p
```

PPTX export is available but experimental:

```bash
slides-grab convert --slides-dir decks/my-deck --output decks/my-deck.pptx
```

## Card News

Use `slides-grab-card-news` for square social cards.

```bash
slides-grab validate --slides-dir decks/cards --mode card-news
slides-grab png --slides-dir decks/cards --slide-mode card-news --resolution 2160p
```

Default to PNG. Only produce PDF/PPTX/Figma outputs when explicitly requested.

## Image Generation And Editing

Use `bananatape` for image projects.

```bash
bananatape create "Hero Image"
bananatape launch hero-image
bananatape status hero-image
bananatape stop hero-image
```

For agent smoke tests, avoid opening a browser:

```bash
BANANATAPE_PROJECTS_DIR=/tmp/bananatape-smoke bananatape create "Agent Smoke Test"
BANANATAPE_PROJECTS_DIR=/tmp/bananatape-smoke bananatape launch agent-smoke-test --no-open --port 45991
curl --fail --silent --show-error http://127.0.0.1:45991/api/projects/current
BANANATAPE_PROJECTS_DIR=/tmp/bananatape-smoke bananatape stop agent-smoke-test
```

## Native PowerPoint

Prefer HTML/PDF/PNG for fidelity. Use native PowerPoint or presentation artifact
tools only when the user explicitly requests native PowerPoint editing.

## Prompt Patterns

```text
$visualization-stack Create an executive deck from this memo. Avoid generic SaaS visuals.
```

```text
$slides-grab-card-news Turn this product update into 6 Instagram-ready cards.
```

```text
$bananatape Create three poster directions and refine the strongest one.
```

