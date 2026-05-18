# Upstreams

- `slides-grab`: https://github.com/NomaDamas/slides-grab
- `bananatape`: https://github.com/NomaDamas/bananatape

`slides-grab` is the primary deck workspace, visual editor, validator, and
export pipeline. It requires Node.js 20+.

`bananatape` is the primary local image generation and editing workspace. It
requires Node.js 22+.

Use the npm CLIs as runtime truth:

```bash
npm outdated -g slides-grab bananatape --json
npm install -g slides-grab@latest bananatape@latest
npm ls -g --depth=0 slides-grab bananatape
slides-grab --help
bananatape --help
```
