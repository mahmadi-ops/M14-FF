# Claude workflow — MATH 14 course notes (PreTeXt book)

This repo is the MATH 14 (Calculus IV, SCU) completed lecture-notes book,
published to https://mahmadi-ops.github.io/MATH-14/ by
`.github/workflows/pretext-deploy.yml` on every push to `main` (the web
book, with its PDFs beside it: see "PDFs" below). Page filenames on the site come from
the `xml:id` of each section (e.g. `sec-parametrization.html`).

Do **not** reorganize the book: no renaming files, no moving sections, no
changing `publication/`, `project.ptx`, or the chapter order in
`source/main.ptx` beyond what the desk workflow below requires.

Companion repos: `mahmadi-ops/MATH14-Skeletal` (the skeletal notes, the
ten assignments, the four review sets, and solution release are posted
from there, not here) and `mahmadi-ops/MATH14-Syllabus-Fall2026` (the
syllabus; posting never touches it).

## PDFs

At the instructor's request (Dec 2026) this book can be downloaded as a
PDF, whole or one section at a time, with the **Book PDF** and **Section
PDF** buttons of the MATH 53 notes; the same code is in every MATH 13 and
MATH 14 book, skeletal and completed, so keep the copies alike.
`.github/workflows/pretext-deploy.yml` runs `scripts/build-site.sh`, which
builds the web book as before, then the existing `print` target of
`project.ptx` (left untouched), copies the PDF to `output/web/math14-course-notes.pdf`,
and runs `scripts/split_section_pdfs.py`, which cuts it into
`output/web/section-pdfs/<section id>.pdf` and writes `output/web/pdfs.json`
(the book PDF, and every page of a section mapped to its file).

- Sections do **not** start on a new page (the instructor's choice for the
  completed notes, unlike the skeletal books), so on a page two sections
  share, each section's file blanks out the other's part. The first
  section of a chapter keeps the chapter heading and introduction.
- Only posted sections are in the PDF, so a section's file appears on the
  deploy that posts it and goes when it is unposted.
- `xsl/custom-latex.xsl` gives each local video without a `@preview` the
  play-button still (`assets/play-button.png`) in the PDF only, where
  PreTeXt would otherwise print "BUG: PREVIEW NOT HANDLED"; the web
  pages keep the video's own first frame.
- `assets/custom.js` and `assets/custom.css` read `pdfs.json` and add the
  **Book PDF** button to the navbar and, on a section's pages (its
  subsections included), the outlined **Section PDF** button before it,
  which shows the section number on phones. Without `pdfs.json` (a plain
  `pretext build web`) there are none.
- The PDF never blocks posting: if the print build fails, or LaTeX reports
  an error, the web book deploys without PDFs and the log says why; the
  split skips, with a warning, anything it cannot line up.

## The Posting Desk (MATH 14)

The instructor's control panel:
https://claude.ai/code/artifact/a3e93642-a2cb-47f4-9654-f5eb959ea9cb

It works exactly like the MATH 13 desk, whose rulebook is
`mahmadi-ops/M13-Mehdi/CLAUDE.md`: the request kinds, the instructor
saying "check the MATH 14 posting desk" in chat, the standing
authorization to commit panel-initiated changes straight to `main` (still
validated first), never inventing content, and updating the panel on top
of its current version afterwards. Facts specific to this book:

- `scripts/desk_action.py post-notes|unpost-notes <xml:id> [<xml:id> ...]`
  toggles a section's `<xi:include>` with the UNPOSTED wrapper. The
  chapters are inline in `source/main.ptx`, so a chapter with no live
  section is wrapped whole in `<!-- HIDDEN-CHAPTER-BEGIN ...
  HIDDEN-CHAPTER-END -->` (its includes bare inside, since a comment cannot
  nest one), and `ch-coming-soon.ptx` stands in while no real chapter is
  visible. Never hand-edit those wrappers; run the script. Several ids in
  one call are one change checked as a whole, which is how sets that cite
  each other go up or down together, and how a clean slate is done.
- A section that cites an earlier one cannot go up alone: the script bails
  on a dangling cross-reference and restores every file. Post the cited
  section with it, in the same call.
- `frontmatter.ptx` and `introduction.ptx` are always live and must never
  `<xref>` toggleable content (the introduction now names the AI-tutor
  guide in plain text for that reason).
- `.github/workflows/desk-requests.yml` applies `desk-requests/*.json`
  committed by the panel's instant path and redeploys.
- This book carries **no assignments or review sets** (removed Oct 2026
  at the instructor's request): the Assignments and Review Problems
  chapter and the hidden written-assignments chapter are gone from
  `source/main.ptx`, and `scripts/desk_action.py` has no topics for them,
  so a desk click cannot bring them back. The `hw*-*.ptx` and
  `review*-*.ptx` files stay in `source/`, unbuilt, as an archive only;
  the skeletal book is where the sets are posted and where the desk
  releases solutions. Do not re-include them unless the instructor asks.
  `<version include="none"/>` in `publication/publication.ptx` stays as it
  is (its comment explains why the line must not be deleted).

## Validating a change

Before any push: `xmllint --noout source/<file>.ptx` on every touched
file, `python3 scripts/desk_action.py` reports dangling cross-references
itself, and a `workflow_dispatch` of `pretext-deploy.yml` on the branch is
the build check (the PreTeXt CLI does not install in the Claude session).
Never mark anything posted on the desk before the corresponding push to
`main` has been made.
