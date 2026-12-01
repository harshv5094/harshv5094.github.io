# My Website

Personal static website built with [Hugo](https://gohugo.io). The layout is
self-contained in this repository — there is no external theme or submodule.

The design is adapted from [gpanders.com](https://gpanders.com) (MIT), uses the
[Gruvbox](https://github.com/morhetz/gruvbox) color palette, and is set in
[Maple Mono](https://fontsource.org/fonts/maple-mono). See [NOTICE](NOTICE) for
third-party attribution.

## Local development

```bash
hugo server
```

Build the production site:

```bash
hugo --gc --minify
```

The generated site is written to `public/`.
