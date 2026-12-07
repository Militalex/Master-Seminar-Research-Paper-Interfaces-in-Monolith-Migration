#import "@preview/charged-ieee:0.1.4": ieee
#import "template-Functions-V1.3a.typ": *

// Own Commands
#let citeauthor(cite-label) = {
  cite(cite-label, form: "author", style: "apa")
  h(0.1em)
  cite(cite-label, form: "normal")
}

#let template-setup(
  doc-title: [Beispiel Titel: Bitte anpassen],
  render-notes: true,
  render-todos: true,
  doc-authors: (
    (
      name: "Alexander Ley",
      department: [Computer Science Department],
      organization: [University of applied science Bonn-Rhein-Sieg],
      location: [Sankt Augustin, Germany],
      email: "LeyAlexander6@outlook.com"
    ),
  ),
  doc-abstract: none,
  bib-path: "/00 assets/refs.bib",
  doc-index-terms: (),
  doc-figure-supplement: [Fig.],
  bib-style: "ieee",
  body
) = {
  set page(header: counter(footnote).update(0))

  // Verringert den vertikalen Abstand für alle Block-Zitate
  show quote.where(block: true): set block(
    above: 1.5em,
    below: 1.5em,
  )

  // Load IEEE Template
  show: ieee.with(
    title: doc-title,
    authors: doc-authors,
    index-terms: doc-index-terms,
    abstract: doc-abstract,
    //bibliography: bibliography(bib-path, style: bib-style),
    figure-supplement: doc-figure-supplement,
  )

  show ref: it => {
    let el = it.element
    if el == none or el.func() != heading or it.supplement != auto {
      return it
    }

    let previous-headings = query(
      heading.where(level: 1).before(el.location(), inclusive: true)
    )
    let parent = previous-headings.last()

    if parent != none and parent.body == [Appendix] and el.level == 2 {
      let appendix-number = counter(heading).at(el.location()).last()
      link(el.location(), [Appendix #numbering("A", appendix-number)])
    } else {
      it
    }
  }

  render-notes-state.update(render-notes)
  render-todos-state.update(render-todos)
  body
}