# LEEM website

Website of the **Laboratory of Electronic Structure of Materials (LEEM)**, ICMAB-CSIC.

Built with [Hugo](https://gohugo.io/) (extended, ≥ 0.146). The design is ported from the JPhD2026
static template: Bootstrap 5.3 + the Manrope typeface, with a `leem-*` component layer in
`assets/css/styles.css`.

## Looking at the site

Three ways, depending on what you want:

```bash
./preview.sh            # -> preview/index.html, just double-click it
hugo server             # live preview on http://localhost:1313/, reloads on save
hugo --minify           # the real build, into public/, for the web server
```

**`./preview.sh` is the one that behaves like a plain HTML site.** It writes a
self-contained copy into `preview/` using relative paths and `.html` file names, so you can
double-click `preview/index.html` — or email the folder to someone — and every page, image and
style works with no server and no internet. Re-run it after you change anything.

`hugo server` is nicer while you are actually editing, because it reloads the page as you save.

`hugo --minify` writes `public/`, which is what goes on the web server. That build uses absolute
`https://leem.icmab.es/` URLs, so it does **not** work by double-clicking — that is what
`preview.sh` is for.

## No external dependencies

Bootstrap and the Manrope typeface are self-hosted in `assets/vendor/` and `static/fonts/`, and get
bundled into one CSS and one JS file at build time. The site makes no request to any CDN or to
Google Fonts — which keeps it working offline, keeps it fast on a slow connection, and avoids
sending visitors' IP addresses to a third party (a real consideration for a public EU institute).

To update Bootstrap later, replace the two files in `assets/vendor/bootstrap/`.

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
  vendor/             self-hosted Bootstrap + Manrope @font-face rules
static/
  images/             served as-is, for images referenced from Markdown
  fonts/              the Manrope .woff2 files
layouts/              templates
preview.sh            builds the double-clickable copy
```

You normally only ever touch `content/` and `data/`. Everything else is machinery, and `public/`
and `preview/` are generated output — never edit those, they get wiped on each build.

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
