# LEEM website

Website of the **Laboratory of Electronic Structure of Materials (LEEM)**, ICMAB-CSIC.

Built with [Hugo](https://gohugo.io/) (extended, ≥ 0.146). The design is ported from the JPhD2026
static template: Bootstrap 5.3 + the Manrope typeface, with a `leem-*` component layer in
`assets/css/styles.css`.

## Running it

```bash
hugo server -D          # live preview on http://localhost:1313/
hugo                    # production build into public/
```

`hugo.toml` ships with `baseURL = "https://leem.icmab.es/"`. Nothing else needs configuring.

## Where things live

```
content/            Markdown — this is what you edit day to day
  _index.md           home page (hero text + the three tiles)
  research/           one file per research line
  members/            one file per person
  publications/       intro text only; the list itself comes from data/
  software/           one file per code
  jobs/, contact/     single pages
data/
  alumni.yaml         former members (names only, no pages)
  publications.yaml   the "selected publications" list
assets/
  css/styles.css      the whole design system
  js/main.js          navbar + hero-height sync
  images/             processed by Hugo (resized/cropped at build time)
static/images/        served as-is, for images referenced from Markdown
layouts/              templates
```

## Common edits

### Add a member

Create `content/members/firstname-lastname.md`:

```yaml
---
title: "Jane Doe"
honorific: "Dr."            # optional
group: "Postdocs"           # must match one of params.memberGroups in hugo.toml
role: "Postdoctoral Researcher"
weight: 50                  # ordering within the group, low first
photo: "images/members/jane-doe.jpg"   # path under assets/
email: "jdoe@icmab.es"
orcid: "0000-0000-0000-0000"
googleScholar: "https://scholar.google.com/citations?user=..."
---

## Biography

...
```

Put the photograph in `assets/images/members/`. Hugo crops it to a square avatar and **never
upscales**, so supply at least 320 px on the short side.

Groups and their order are set by `params.memberGroups` in `hugo.toml`.

### Move someone to former members

Delete their page from `content/members/` and add their name to `data/alumni.yaml`.

### Add a research line

Create `content/research/some-topic.md` with `weight`, `summary`, `category`, and optionally
`image` / `imageAlt` / `imageCaption` (path under `assets/`). Set `featured: true` to have it appear
on the home page too. Cards alternate white/blue automatically.

### Add a publication

Append an entry to `data/publications.yaml`. Entries are grouped by year, newest first. Wrap group
members' names in `<span class="leem-self">…</span>` to bold them.

### Change the navigation

Edit the `[[menu.main]]` blocks in `hugo.toml`. The blue button on the right is `params.cta`.

## Deploying

`hugo` writes a self-contained static site to `public/`. Copy that directory to the web server —
there is no server-side component.
