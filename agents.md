# Project Guide for AI Agents

## Project

This repository contains a master's seminar and systematic literature review (SLR), written in
Typst and edited in VS Code with the TinyMist Typst LSP. The work is conducted individually by one
master's student; do not assume a team or shared authorship.

The review studies interface design after monolith decomposition during migration to microservices.
The authoritative research questions are in `00 assets/figures/research questions.typ`; the SLR
protocol is in `05 SLR/SLR_Protocoll.typ`. Zotero is used to manage and screen records.

## SLR screening

The authoritative inclusion and exclusion criteria are in
`00 assets/figures/inclusion criteria.typ` and `00 assets/figures/exclusion criteria.typ`. Keep
those files as the source of truth rather than duplicating their wording here.

- A study must meet **all** inclusion criteria and **none** of the exclusion criteria.
- It must substantively address microservice interfaces after monolith decomposition; merely
  mentioning REST, an API gateway, or another technology is insufficient.
- Peer review is not required; relevant grey literature and posters may qualify if they provide
  enough information. Whole books are excluded, but individual chapters are eligible.
- Follow the screening stages in the SLR protocol. If eligibility is unclear, assess the full text;
  exclude records whose full text is unavailable or insufficient to determine eligibility.

## Typst

- Shared template functions are in `00 assets/template-Functions-V1.3a.typ`. Reuse its `barChart()`
  helper for plots; it is implemented with lilaq 0.6.0.
- TinyMist's bundled Typst engine supports modern array methods. Use `.sorted()`, not `.sort()`;
  check TinyMist's Problems panel when validating Typst changes.

## Zotero export

`02 Literature Review/zotero_export.py` exports Zotero collection items to Typst notes and optionally
PDFs. It copies the database before processing and compiles PDFs with a thread pool.

- Keep Ethereal Etcher tag parsing generic: new hierarchical tag paths must not require
  hard-coded cases. Metadata blocks render Citation and Rating first, followed by the hierarchy and
  regular tags.
- The script requires Python 3.11+, pypandoc, and the Typst CLI. Missing PDFs, empty notes, or
  unmatched tags should produce warnings rather than abort the entire export.
