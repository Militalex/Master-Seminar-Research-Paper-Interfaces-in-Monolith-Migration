# Project Guide for AI Agents

## Project and Systematic Literature Review (SLR)

This repository contains Master seminar documents written in **Typst**, edited in VS Code with
the **TinyMist** Typst LSP. Shared template helpers are in
`00 assets/template-Functions-V1.0a.typ`.

The SLR protocol is `05 SLR/SLR_Protocoll.typ`; Zotero is used for screening. The review studies
interface design after monolith decomposition during migration to microservices. It asks which
methods define service interfaces after service identification, how they are implemented and how
mature they are, which interface types, patterns and metrics they use, and how they are evaluated.

### Research questions
- (RQ1) Which methods and procedures exist for defining service interfaces after the service identification phase in the migration from monoliths to microservices?
  - How are they implemented?
  - Ho mature are they?
+ (RQ2) Which types, patterns and metrics are used in the examined methods and procedures?
+ (RQ3) How are the methods and procedures evaluated?

### Inclusion:
- (IC1) The study investigates the migration, decomposition, or modernization of a monolithic application into microservices.
- (IC2) The study addresses the identification, definition, design, derivation, or evaluation of microservice interfaces.
- (IC3) The study provides sufficient information to answer at least one research question.

### Exclusion:
- (EC1) The record is not a scientific contribution. Peer review is not required and grey literature is eligible.
- (EC2) The record is a whole book, but single book chapters are allowed.
- (EC3) The study does not concern migration from monoliths to microservices.
- (EC4) The study does not mention interfaces or it only mentions them as technology (e.g. REST or API-Gateway) but don't address their identification, definition, design or evaluation.
- (EC5) The full text is unavailable or does not provide enough information to assess eligibility.

### Screening rules

- Include a study only if it meets **all** ICs and **none** of the ECs: it must concern migration
  from monoliths to microservices, substantively address microservice interface identification,
  definition, design, derivation or evaluation, and provide enough information to answer at least
  one research question.
- Merely mentioning technologies such as REST or an API Gateway is insufficient.
- Exclude non-scientific records (e.g. tables of contents). Peer review is not required; relevant
  grey literature is eligible. Whole books are excluded, but individual book chapters are allowed.
- Do not exclude posters solely by format. Apply the information-sufficiency criterion; poster-only
  abstracts without enough detail do not qualify.
- Use title and abstract for initial screening. If eligibility is unclear, check the full text.
  Exclude records whose full text is unavailable or insufficient to assess eligibility.

## Typst and lilaq

- TinyMist's bundled Typst engine was verified with modern array methods (≥ 0.12). Use
  `.sorted()`, not `.sort()`; sort-name errors are not evidence of an outdated engine.
- For array extrema:
  ```typ
  let sorted-values = values.sorted()
  let minimum = sorted-values.first()
  let maximum = sorted-values.last()
  ```
- `if … else` is an expression. In supported engines, `..if condition { array }` can omit `else`:
  the false branch spreads `none` as no arguments. Treat TinyMist's Problems panel as authoritative
  for the bundled engine.
- Plotting uses `#import "@preview/lilaq:0.6.0" as lq`. To label bars, use `lq.place` with
  `zip`/`map` and spread the resulting array:
  ```typ
  lq.diagram(
    ...,
    lq.bar(range(ys.len()), ys),
    ..range(ys.len()).zip(ys).map(((x, y)) =>
      lq.place(x, y, align: bottom, pad(0.2em)[*#y*])
    )
  )
  ```
- Add headroom to the y-axis for labels, e.g. `yaxis: (lim: (yMin, maxVal + 4))`.
- References: https://lilaq.org/docs/reference/bar,
  https://lilaq.org/docs/reference/place, https://lilaq.org/docs/reference/axis.

## Zotero export

`zotero_export.py` exports collection items to Typst notes and optionally PDFs. It copies the
Zotero database to avoid locking the original, resolves the target collection with
`load_collections`, `find_target_collection`, and `get_descendant_collection_ids`, then processes
item metadata, PDF attachments, notes, and tags.

`parse_ethereal_tags` separates `#`-prefixed hierarchical Ethereal Etcher tags from regular tags
and extracts ratings, progress, source information, refinement criteria, and extra notes.
`build_metadata_blocks` renders Citation and Rating first, the hierarchy as nested `#block`s, and
regular tags in a final `Tags` block. The hierarchy is generic; new tag paths should not need
hard-coded cases. PDF compilation uses a thread pool (`TYPST_COMPILE_WORKERS`).

The script requires Python 3.11+, pypandoc for HTML-to-Typst conversion, and the Typst CLI for PDF
compilation. Missing PDFs, empty notes, or unmatched tags should produce warnings rather than
abort the entire export.
