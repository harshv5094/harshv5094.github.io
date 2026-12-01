# My Website

Personal static website built with [Hugo](https://gohugo.io). The layout is
self-contained in this repository — there is no external theme or submodule.

The design is adapted from [gpanders.com](https://gpanders.com) (MIT), uses the
[Gruvbox](https://github.com/morhetz/gruvbox) color palette, and is set in
[Maple Mono](https://fontsource.org/fonts/maple-mono). See [NOTICE](NOTICE) for
third-party attribution.

## Comments

Comments are powered by [giscus](https://giscus.app) and stored as GitHub
Discussions. Configure them under `[params.giscus]` in `hugo.toml`; the repo and
category IDs come from [giscus.app](https://giscus.app). Posts can opt out with
`comments: false` in their front matter.

The iframe uses `static/giscus/gruvbox.css`, which imports giscus's built-in
Gruvbox theme and adds Maple Mono.

## Local development

```bash
hugo server
```

Build the production site:

```bash
hugo --gc --minify
```

The generated site is written to `public/`.
