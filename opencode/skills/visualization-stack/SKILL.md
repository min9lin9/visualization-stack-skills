---
name: visualization-stack
description: Use when OpenCode work involves image generation, image editing, visual annotation, slides, PPT, PPTX, PDF decks, card news, or presentation visualization.
compatibility: opencode
---

# Visualization Stack

Use `slides-grab` and `bananatape` as the default visualization stack.

## Routing

- Slides, decks, PPT/PPTX, PDF, PNG, card news: `slides-grab`.
- Image generation, image editing, reference images, visual annotations:
  `bananatape`.

## Commands

```bash
npm outdated -g slides-grab bananatape --json
npm install -g slides-grab@latest bananatape@latest
slides-grab list-styles
slides-grab list-templates
slides-grab validate --slides-dir decks/<name>
slides-grab png --slides-dir decks/<name> --resolution 2160p
slides-grab pdf --slides-dir decks/<name> --output decks/<name>.pdf
```

```bash
bananatape create "Project Name"
bananatape launch project-name
bananatape status project-name
bananatape stop project-name
```

## Rules

- Before visualization work, check `slides-grab` and `bananatape` for npm
  updates and install updates when available.
- Validate slide work before export.
- Treat PPTX conversion as experimental / unstable.
- Keep project files editable and local.
- Do not write secrets to files or modify Codex auth files.
