// --- Template Functions:

// --- Imports:
#import "@preview/taskize:0.2.5": tasks
#import "@preview/simple-plot:0.9.1": data, plot
#import "@preview/lilaq:0.6.0" as lq

// --- Custom Befehle:

// Farben
#let blue = rgb("#698CF1")
#let green = rgb("#00AE04")
#let red = rgb("#FF0000")
#let darkRed = rgb("#A30000")
#let yellow = rgb("#FEC800")
#let orange = rgb("#FF7D2E")
#let magenta = rgb("#FF00FF")
#let lightBlue = rgb("#00CDFF")
#let lightGreen = rgb("#8DD100")
#let darkBlue = rgb("#0007A3")
#let academicBlue = rgb("#5d86af")
#let academicGreen = rgb("#108249")
#let purple = rgb("#9700FF")
#let pink =  rgb("#ff6581")

#let backColor = rgb("#ccf0fd42")
#let borderColor = luma(0)
#let gridColor = rgb("#afd0fc")

// Strokes
#let border = 0.5pt + borderColor
#let gridLines = 1pt + gridColor
#let minorGridLines = 0.2pt + gridColor

// Notes and Todos
#let render-notes-state = state("render-notes", true)
#let render-todos-state = state("render-todo", true)
#let note(body) = context {
  if render-notes-state.get() {
    text(fill: darkRed)[#v(1em)*NOTES:*\ #body]
  } else {
    []
  }
}
#let todo(body) = context {
  if render-todos-state.get() {
    text(fill: purple)[*< TODO: #body >*]
  } else {
    []
  }
}

// Markieren
#let underlineText = underline
#let mark(color: magenta, underline: false, bold: true, ..args) = {
  let argArr = args.pos()
  let n = argArr.len()
  if (n == 2){
    color = argArr.remove(0)
  }
  let body = argArr.join()
  body = text(fill: color, body)
  body = if bold { strong(body) } else { body }
  body = if underline { underlineText(body) } else { body }
  body
}
#let markColor(color, ..body) = mark(color, body)
#let customLink(
  url,
  body,
  color: academicBlue.darken(30%),
  underline: true,
  bold: false,
) = {
  mark(color, underline: underline, bold: bold, link(url, body))
}

// Format
#let headingFunc(numbering: false, pBreak: true, body) = [
  #if (pBreak) {
    pagebreak()
  }
  #if (numbering == false) {
    set heading(numbering: none)
    [= #body]
  } else {
    [= #body]
  }
]


//Boxen
#let stBox(width: auto, height: auto, fill: rgb("#ffffff00"), inset: 0em, alignment: left, body) = block(
  width: width,
  height: height,
  fill: fill,
  radius: 4pt,
  inset: inset,
  stroke: border,
)[#align(alignment)[#body]]

#let contentBox(fill: backColor, alignment: left, body, width: 100%, inset: 0.75em) = stBox(width: width, inset: inset, fill: fill, alignment: alignment)[#body]

#let imgBox(inset: 0.25em, alignment: center, body) = {
  align(alignment)[
    #stBox(inset: inset)[#body]
  ]
}

// Quotes
#let blockQuote(textColor: black, marks: "\"", bold: true, italic: true, dist: 0em, author: none, box: false, quote) = align(center)[
  #v(dist)
  #let content = {
    if italic {
      [#mark(textColor, bold: bold)[_#marks #quote #marks _]]
    } else {
      mark(textColor, bold: bold)[#marks #quote #marks]
    }
    if author != none {
      align(right, [#author])
    }
  }

  #if box {
    contentBox(alignment: center, content)
  } else {
    content
  }

  #v(dist)
]

// Antwort Umgebungen
#let karos(height, task: "", alignment: left, inset: 0.5em, ..body) = {
  let muster = tiling(size: (5mm, 5mm))[
    #place(rect(width: 5mm, height: 5mm, stroke: gridLines))
  ]
  block(width: 100%, height: height)[#{
      // Task Rendering
      if (task != "") {
        place[
          #if (task != "") {
            grid(
              columns: task.clusters().len(),
              gutter: 0pt,
              ..task
                .clusters()
                .map(c => {
                  if (c == "*") {
                    c = "⋅"
                  }
                  if (c == "," or c == ".") {
                    block(width: 0mm, height: 5mm, align(center + horizon, c))
                  }else {
                    block(width: 5mm, height: 5mm, align(center + horizon, c))
                  }
                })
            )
          }
        ]
      }
      // Body Rendering
      stBox(width: 100%, height: height, fill: muster)[
        #if (body.pos().len() > 0) {
          block(width: 100%, height: height, inset: inset)[
            #align(alignment)[
              #for b in body.pos() { b }
            ]
          ]
        }
      ]
    }
  ]
}

#let karopage(headerAndFooter: false, margin: 1cm, amount: 1, ..body) = {
  pagebreak()
  set page(
    ..(
      if (not headerAndFooter){
        (
          margin: margin,
          header: none,
          footer: none
        )
      } else {
        (
          margin: (
            left: margin,
            right: margin
          )
        )
      }
    ),
  )
  for i in range(0, amount){
    karos(1fr, ..body)
    if (i < amount - 1){
      pagebreak()
    }
  }
  context {
    let current = counter(page).get().first()
    let total = counter(page).final().first()
    // Nur einen Pagebreak ausführen, wenn wir NICHT auf der letzten Seite sind
    if current < total {
      pagebreak()
    }
  }
}

#let nebenrechnung(height, ..body) = karos(height)[
  #underline[Platz für Nebenrechnungen:]\
  #if (body.pos().len() > 0) {
    for b in body.pos() { b }
  }
]

#let lines(height, height-snapping: true, alignment: left, ..body) = {
  set enum(spacing: 4.5mm)
  if height-snapping and height != auto {
    height = height / 10 * 7
  }
  let muster = tiling(size: (5mm, 7mm))[
    #place(line(stroke: gridColor + 1.75pt))
  ]
  stBox(width: 100%, height: height, fill: muster)[
    // Body Rendering
    #if (body.pos().len() > 0) {
      block(width: 100%, height: height, inset: 4mm)[
        #align(alignment)[
          #set par(leading: 4.5mm)
          #for b in body.pos() { b }
        ]
      ]
    }
  ]
}

#let checkBox(checked: false, symbol: "✓", size: 9pt, body) = {
  let cBox = if checked {
    rect(width: size, height: size, stroke: 0.75pt)[
        #grid(
          columns: (1fr, auto, 1fr),
          align: center + horizon,
          [#v(1fr)],[#text(size: size * 0.9)[*#symbol*]],[#v(1fr)]
        )
      ]
    }
    else {
      rect(width: size, height: size, stroke: 0.75pt)
    }
  [
    #grid(
      columns: (auto, auto),
      align: (center + top, left),
      gutter: 0.5em,
      [#cBox], [#body],
    )
  ]
}

// Antwortlinie
#let answer(hoehe: auto, color: blue, ..body) = {
  let pos = body.pos()
  let fixed_w = none
  let body = []

  if pos.len() == 1 {
    let arg = pos.at(0)
    if type(arg) in (content, str) {
      body = arg
    } else {
      fixed_w = arg
    }
  } else if pos.len() >= 2 {
    fixed_w = pos.at(0)
    body = pos.at(1)
  } else {
    fixed_w = 3em
  }

  // Prüfen, ob die Antwort komplett leer ist
  let ist_leer = (body == [] or body == "")

  context {
    let final_w = if fixed_w == none {
      auto
    } else if type(fixed_w) == length {
      let text_w = measure(mark(color: blue, body)).width
      if text_w > fixed_w { auto } else { fixed_w }
    } else {
      fixed_w
    }

    box(
      width: final_w,
      height: hoehe,
      stroke: (bottom: 0.5pt),
      // baseline: 20% wurde entfernt, da Typst das jetzt nativ über den Text ausrichtet
      inset: (bottom: 2pt),
    )[
      #align(center)[#mark(color)[
        // Wenn leer, tricksen wir Typst mit einem versteckten "X" aus:
        #if ist_leer { hide[X] } else { body }
      ]]
    ]
  }
}

// Versteckte Antworten
#let tape_hidden = state("tape_hidden", true)

#let tape(body) = {
  let tape_farbe = rgb(0, 102, 204, 70%)
  let streifen_farbe = rgb(0, 80, 180, 50%)

  // Washi-Tape Muster definieren
  let tape_muster = tiling(size: (10pt, 10pt))[
    #place(line(start: (0%, 100%), end: (100%, 0%), stroke: 2pt + streifen_farbe))
  ]

  // Der context-Block muss JETZT schon starten, um den State abzufragen
  context {
    let ist_versteckt = tape_hidden.get()
    // Dein optimierter Code für das versteckte Tape
    let groesse = measure(hide[#body])
    let hoehe = groesse.height + 8pt

    // Berechnung der Zacken
    let zacken_groesse = 2.5pt
    let anzahl_zacken = int(hoehe / (zacken_groesse / calc.sqrt(2)))

    // Schleife für die Zacken-Reihe
    let zacken_rand = stack(
      spacing: 0pt,
      ..range(anzahl_zacken + 1).map(_ => rotate(45deg)[#square(
        size: zacken_groesse / calc.sqrt(2),
        fill: white,
        stroke: none,
      )]),
    )
    if ist_versteckt {
      box(
        fill: tape_farbe,
        inset: (x: 8pt, y: 4pt),
        radius: 1pt,
        baseline: 10%,
        stroke: 0.3pt + backColor,
      )[
        #place(dx: -8pt, dy: -4pt, rect(width: groesse.width + 16pt, height: hoehe, fill: tape_muster, stroke: none))
        #place(dx: -9pt, dy: -4pt, zacken_rand)
        #place(dx: groesse.width + 7pt, dy: -4pt, zacken_rand)
        #hide[#body]
      ]
    } else {
      // Dein Code für den aufgedeckten Zustand
      box(
        fill: rgb("#b4d8ff"),
        inset: (x: 8pt, y: 4pt),
        baseline: 10%,
      )[
        #place(dx: -9pt, dy: -4pt, zacken_rand)
        #place(dx: groesse.width + 7pt, dy: -4pt, zacken_rand)
        #body
      ]
    }
  }
}

// Koordinatensystem
#let coordinateSystem(
  symMinMaxXY: none,
  symMinMaxX: none,
  symMinMaxY: none,
  minX: 0,
  maxX: 2,
  minY: 0,
  maxY: 2,
  width: 0,
  height: 0,
  scale: 1,
  headline: [],
  boxWidth: auto,
  boxHeight: auto,
  show-labeling: true,
  show-origin: true,
  show-xticks: true,
  show-yticks: true,
  xtick-lbl: (),
  ytick-lbl: (),
  graphs: (),
  color-palette: (blue, red, green, orange, purple, magenta, color.fuchsia, color.maroon),
  ..sink,
) = {
  // Using symMinMaxX
  if (symMinMaxX != none){
    if (symMinMaxX < 0){
      symMinMaxX = -1 * symMinMaxX
    }
    minX = - symMinMaxX
    maxX = symMinMaxX
  }

  // Using symMinMaxY
  if (symMinMaxY != none){
    if (symMinMaxY < 0){
      symMinMaxY = -1 * symMinMaxY
    }
    minY = - symMinMaxY
    maxY = symMinMaxY
  }


  // Using symMinMaxXY
  if (symMinMaxXY != none){
    if (symMinMaxXY < 0){
      symMinMaxXY = -1 * symMinMaxXY
    }
    minX = - symMinMaxXY
    maxX = symMinMaxXY
    minY = - symMinMaxXY
    maxY = symMinMaxXY
  }

  // Show Labeling
  if (not show-labeling){
    show-origin = false
    show-xticks = false
    show-yticks = false
  }

  // Calculate Width
  if (xtick-lbl.len() >= 1) {
    maxX = xtick-lbl.len() + 1
  }
  let w = maxX - minX
  if (width != 0) {
    w = width
  }

  // Calculate Height
  if (ytick-lbl.len() >= 1) {
    maxY = ytick-lbl.len() + 1
  }
  let h = maxY - minY
  if (height != 0) {
    h = height
  }

  let plot-graphs = graphs
    .enumerate()
    .map(((i, graph)) => {
      let farb-index = calc.rem(i, color-palette.len())
      let gewaehlte-farbe = color-palette.at(farb-index)

      if type(graph) == array {
        // simple-plot akzeptiert Arrays direkt als Punkt-Listen
        (data: graph, stroke: gewaehlte-farbe + 1.5pt)
      } else if type(graph) == function {
        // WENN es eine normale Funktion ist (z. B. x => x + 2)
        (fn: graph, stroke: gewaehlte-farbe + 1.5pt)
      } else {
        graph
      }
    })

  align(center)[
    #stBox(width: boxWidth, height: boxHeight, inset: 0.75em, fill: white, alignment: center)[
      #if (headline != []) {
        headline
      }
      #plot(
        width: w,
        height: h,
        scale: scale,
        xmin: minX,
        xmax: maxX,
        ymin: minY,
        ymax: maxY,
        axis-x-extend: (0, 0),
        axis-y-extend: (0, 0),
        ..(
          if (not show-xticks) {
            (
              xtick: (),
            )
          }
        ),
        ..(
          if (not show-yticks) {
            (
              ytick: (),
            )
          }
        ),
        ..(
          if (xtick-lbl.len() > 0 and show-xticks) {
            (
              xtick: range(1, xtick-lbl.len() + 1),
              xtick-labels: xtick-lbl,
            )
          }
        ),
        ..(
          if (ytick-lbl.len() > 0 and show-yticks) {
            (
              ytick: range(1, ytick-lbl.len() + 1),
              ytick-labels: ytick-lbl,
            )
          }
        ),
        show-grid: true,
        minor-grid-step: 4,
        show-origin: show-origin,
        style: (
          grid: (
            major: (stroke: gridLines),
            minor: (stroke: minorGridLines),
          ),
        ),
        ..plot-graphs,
        ..sink,
      )
    ]
  ]
}

// Säulendiagramm
#let bar-chart-colors = (
  rgb(63, 144, 218),
  rgb(255, 169, 14),
  rgb(189, 31, 1),
  rgb(148, 164, 162),
  rgb(131, 45, 182),
  rgb(169, 107, 89),
  rgb(231, 99, 0),
  rgb(185, 172, 112),
  rgb(113, 117, 129),
  rgb(146, 218, 221),
)

#let barChart(
  x-labels,
  showNumbers: false,
  legend: none,
  colors: bar-chart-colors,
  legend_placement: right + top,
  legend_dx: 0pt,
  legend_dy: 0.25em,
  ..bars
) = {
  show: lq.show_(
    lq.tick-label.with(kind: "x"),
    it => box(
      width: 0pt,
      align(right, rotate(-45deg, reflow: true, it))
    ),
  )
  let x = range(x-labels.len())
  let series = bars.pos()

  // Globales Maximum über alle Reihen hinweg
  let y-sorted = series.flatten().sorted()
  let yMin = if y-sorted.first() < 0 {y-sorted.first()} else {0}
  let yMax = y-sorted.last() + y-sorted.last() / 8

  // Anzahl der Datenreihen → Breite und Versatz berechnen
  let n = series.len()
  let bar-width = 0.8 / n                 // 80 % der Kategorie‑Breite, gleichmäßig verteilt
  let offset(i) = (i - (n - 1) / 2) * bar-width // zentrierter Versatz pro Reihe

  let label-overlap-threshold = (yMax - yMin) * 0.05
  let label-shift = (yMax - yMin) * 0.06

  assert(colors.len() > 0, message: "Die Farbpalette darf nicht leer sein.")
  let bar-plots = series.enumerate().map(((i, serie)) => {
    lq.bar(
      x,
      serie,
      width: bar-width,
      offset: offset(i),
      fill: colors.at(calc.rem(i, colors.len())),
    )
  })
  let number-labels = if showNumbers {
    series.enumerate().map(((i, serie)) =>
      range(serie.len()).zip(serie).map(((xi, yi)) =>
        {
          let overlaps = if i == 0 {
            0
          } else {
            range(i).filter(j => {
              let previous-y = series.at(j).at(xi)
              let same-height = yi >= previous-y - label-overlap-threshold and yi <= previous-y + label-overlap-threshold
              let too-wide = str(yi).len() + str(previous-y).len() > 2
              same-height and too-wide
            }).len()
          }
          lq.place(
            xi + offset(i),
            yi + overlaps * label-shift,
            align: bottom,
            pad(0.2em)[*#yi*],
            z-index: 6,
          )
        }
      )
    ).flatten()
  } else {
    ()
  }

  let chart = align(
    center,
    lq.diagram(
      legend: none,
      xaxis: (
        ticks: x-labels.enumerate(),
        subticks: none,
      ),
      yaxis: (
        lim: (yMin, yMax),
      ),
      // ---------------------------------------------------
      // Balken für jede Datenreihe (clustered bar chart)
      // `i` ist der Index, `serie` das Tupel mit den y‑Werten
      ..number-labels,
      ..bar-plots,
      // ---------------------------------------------------
      // Werte oberhalb jeder Säule (nur bei showNumbers)
      /*..if showNumbers {
        for (i, serie) in series.enumerate() {
          range(x.len()).zip(serie).map(((xi, yi) => {
            let xi-off = xi + offset(i)
            lq.place(xi-off, yi, align: bottom, pad(0.2em)[*#yi*])
          }))
        }
      }*/
    )
  )

  if type(legend) == array and legend.len() > 0 {
    let legend-cells = legend.enumerate().map(((i, label)) => (
      box(
        width: 1em,
        height: 0.7em,
        fill: colors.at(calc.rem(i, colors.len())),
        radius: 0.25em
      ),
      text(size: 8pt)[#label],
    )).flatten()

    let legend-grid = contentBox(width: auto, inset: 0.5em, alignment: center, fill: aqua.lighten(75%),
      grid(
        columns: (auto, auto),
        align: center + horizon,
        column-gutter: 0.5em,
        row-gutter: 0.5em,
        ..legend-cells,
      )
    )
    chart
    place(
      legend_placement,
      dx: legend_dx,
      dy: legend_dy,
    )[#legend-grid]

    /*grid(
      columns: (auto, auto),
      gutter: 0.2em,
      align: center + horizon,
      chart,
      contentBox(legend-grid, width: auto, inset: 0.5em, alignment: center),
    )*/
  } else {
    chart
  }

/*
  let kategorien = ("Q1", "Q2", "Q3")
  let x = range(kategorien.len())
  align(center)[
    #lq.diagram(
    xaxis: (
      ticks: kategorien.enumerate(),
      subticks: none,
    ),
    lq.bar(
      x, (12, 18, 14),
      width: 0.35,
      offset: -0.18,
      label: "Ist",
    ),
    lq.bar(
      x, (10, 15, 19),
      width: 0.35,
      offset: 0.18,
      label: "Plan",
    ),
  )
    #lq.diagram(
      xaxis: (
        ticks: x-labels.enumerate(),
        subticks: none,
      ),
      yaxis: (
        lim: (yMin, yMax),
      ),
      lq.bar(
        range(y-values.len()),
        y-values
      ),
      lq.bar(
        range(y-values.len()),
        y-values
      ),
      // Werte oberhalb jeder Säule (nur bei showNumbers)
      ..if showNumbers {
        range(y-values.len()).zip(y-values).map(((x, y)) =>
          lq.place(x, y, align: bottom, pad(0.2em)[*#y*])
        )
      }
    )
  ]*/
}
