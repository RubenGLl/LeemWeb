# Content that needs checking before this site goes live

Everything under `content/` was carried over from two sources:

- `Grupo-for-Ruben/` — the previous LEEM site. Its pages are dated **16 Nov 2016**, with a people
  list last touched **3 Sep 2019**.
- `leem-website/` — a Hugo skeleton containing three written-up member bios.

Nothing here has been verified against the present state of the group. The items below are the ones
most likely to be wrong.

## 1. Who is actually still in the group

Every member page carries `lastVerified: "2019-09-03"` in its front matter — that is the age of the
source, not a check. Specific doubts:

| Page | Status on the old site | Why it is doubtful |
|---|---|---|
| `members/jorge-iniguez.md` | Permanent staff, "on leave at LIST" | The leave was already recorded in 2016. If it became permanent he belongs in `data/alumni.yaml`. |
| `members/luciano-colombo.md` | Visitor, "Until Sep 2016" | The visit ended ten years ago. Probably delete. |
| `members/aleandro-antidormi.md` | Visitor, "Until Sep 2016" | Same. |
| `members/konstantin-shapovalov.md` | Postdoc | His email on the 2019 page was already `@u-bordeaux.fr`, so he had likely left. |
| `members/madhura-marathe.md` | Postdoc | 2016-era entry, no bio. |
| `members/konstanze-hahn.md` | Postdoc | 2016-era entry, no bio. |
| `members/andrea-schiaffino.md` | PhD student | 2016-era entry; a PhD started then would have finished. |
| `members/juan-antonio-seijas.md` | PhD student | Same; contact address was a personal Gmail. |
| `members/vladimir-dikan.md` | PhD student | Added 2019; may have finished. |
| `members/hugo-aramberri` | — | Appears as a *current* postdoc on one old page and as a *former* one on another. Currently filed under alumni. |

**Missing entirely:** anyone who joined after September 2019 has no page at all.

## 2. Unverified biographical claims

These came from the `leem-website` skeleton, which also contained obvious placeholders
(`orcid: "0000-0001-XXXX-XXXX"`, `user=XXXXX`), so it was drafted rather than authored:

- **Massimiliano Stengel** — education history (EPFL PhD, UCSB and CECAM postdocs) and the job title
  "Research Professor". The skeleton also claimed he *leads* LEEM; that claim was **not** carried
  over, since nothing in the source material confirms it. Please state who leads the group.
- **Miquel Royo** — the skeleton's education entries (UB, 2009/2011/2015) looked generated and were
  **dropped**. His page now has only material that can be sourced.
- **Job titles generally** — "Research Professor" / "Research Scientist" / "Postdoctoral Researcher"
  were assigned by me to match the old site's grouping. Check them against actual CSIC grades
  (Profesor de Investigación, Investigador Científico, Científico Titular…).

Placeholder ORCIDs and Scholar IDs were **not** copied. Real ones are present only for Alberto
García (ORCID + Scholar), Enric Canadell and Massimiliano Stengel (Scholar), and Riccardo Rurali
(ResearcherID, from the old publications page).

## 3. Photographs

The inherited portraits are very small — Vladimir Dikan's is 46×63 px, Miquel Royo's 54×71,
Massimiliano Stengel's 75×100. The member cards use a 128 px avatar and Hugo never upscales, so they
are presentable, but they will not survive being shown any larger.

**Please supply replacements of at least 320 px on the short side** in
`assets/images/members/`, keeping the existing filenames.

The group photo on `/members/` also dates from 2016 and shows a group that has certainly changed.

`research/nanowires.md` has **no figure** — nothing suitable existed in the old material.

## 4. Facts with an expiry date

- `research/siesta-development.md` still says *"As of November 2016 the paper had more than 6,000
  citations"*. That number is now badly out of date.
- The same page links to an IOP "most influential papers" feature from 2016; check the link resolves.
- `research/low-dimensional-materials.md` describes work as "recent" that was recent in 2016.
- The SIESTA page lists MaX and INTERSECT as related projects — INTERSECT has since finished.

## 5. Things I could not source and left out

- **A group logo.** The header currently renders the wordmark "LEEM" as text over the full name. If
  there is a real logo, drop it in `assets/images/` and edit `layouts/partials/header.html`.
- **A CSIC logo** for the footer — not present in either source folder. The footer shows ICMAB and
  UAB only.
- **Personal homepages.** The old site linked to `member_pages/alberto/`, `member_pages/jorge/` and
  so on, and the skeleton pointed at `https://leem.icmab.es/Grupo/member_pages/…`. I did not carry
  these links over, because I cannot tell whether those pages are still served. If they are, add
  `personalWebsite:` to the relevant member pages — the template already renders it.
- **Publications after 2020.** `data/publications.yaml` holds ten papers gathered from the member
  bios, 2006–2020. The per-author Scholar links on `/publications/` cover the rest.
- **News and Projects sections.** Not built — there was no content for either.

## 6. Site-wide details to confirm

- `hugo.toml` → `email = "info@icmab.es"`. The old skeleton used `contact@leem.icmab.es`; I could not
  confirm that address exists, so the page points at the institute instead. Set a real group address.
- Phone `+34 935 801 853` and fax `+34 935 805 729` come from the 2016 people page.
- The map on `/contact/` is centred on approximate ICMAB coordinates (41.5006 N, 2.1096 E). Nudge the
  `bbox`/`marker` in `layouts/contact/section.html` if the pin is off.
