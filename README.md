# My Website

Personal static website built with [Hugo](https://gohugo.io). The layout is
self-contained in this repository — there is no external theme or submodule.

The design is adapted from [gpanders.com](https://gpanders.com) (MIT), uses the
[Gruvbox](https://github.com/morhetz/gruvbox) color palette, and is set in
[Maple Mono](https://fontsource.org/fonts/maple-mono). See [NOTICE](NOTICE) for
third-party attribution.

## Navigation dropdown

The header includes a **More** dropdown for secondary links.

- Every single page in `content/pages/` is added automatically. The page title is used as the label.
- Pages that already appear in the main menu are not repeated in the dropdown.
- Set `weight` in a page's front matter to control its order; lower values appear first.
- To add a section, such as the blog or a collection of project pages, add its folder path to `params.moreMenu.sections` in `hugo.toml`:

  ```toml
  [params.moreMenu]
  pagesSection = 'pages'
  sections = ['posts', 'aoc']
  ```

  Each section appears as one link and opens its section/list page. The label comes from the section's `_index.md` title, or the folder name if the section has no `_index.md`.
- Change `pagesSection` if your single pages live in a different folder.
- The dropdown is hidden when there are no items.

## Local development

```bash
hugo server
```

Build the production site:

```bash
hugo --gc --minify
```

The generated site is written to `public/`.
