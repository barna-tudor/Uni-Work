#let labeled-list(label, ..items) = grid(
  columns: (auto, 1fr),
  column-gutter: 0.5em,
  label, list(..items),
)

#let labeled-numbered-list(label, ..items) = grid(
  columns: (auto, 1fr),
  column-gutter: 0.5em,
  label, enum(..items),
)

#let accent = rgb("#a684ff")
#let callout-tints = (
  "Teoremă": blue.lighten(30%),
  "Demonstrație": aqua,
  "Observație": fuchsia,
  "Observații": fuchsia,
  "Atenție": red,
  "Exemplu": green,
  "Definiție": purple.lighten(30%),
)
#let callout(
  tint: auto,
  breakable: false,
  position: "single", // "single" | "first" | "middle" | "last"
  no-title: false,
  ..args,
) = {
  assert(position in ("single", "first", "middle", "last"))
  assert(
    args.named().len() == 0,
    message: "callout: unexpected named arguments",
  )

  let pos = args.pos()
  assert(
    pos.len() in (1, 2),
    message: "callout: expected [body] or (title)[body]",
  )
  let (title, body) = if pos.len() == 2 { pos } else {
    ("Observație", pos.first())
  }

  let tint = if tint != auto {
    tint
  } else if type(title) == str {
    callout-tints.at(title, default: accent)
  } else {
    accent
  }

  let joined-above = position in ("middle", "last")
  let joined-below = position in ("first", "middle")
  let r = 5pt

  block(
    width: 100%,
    fill: tint.lighten(88%),
    stroke: (left: 3pt + tint, right: 1pt + tint),
    inset: 10pt,
    radius: (
      top-right: if joined-above { 0pt } else { r },
      bottom-right: if joined-below { 0pt } else { r },
    ),
    breakable: breakable,
    above: if joined-above { 0pt } else { auto },
    below: if joined-below { 0pt } else { auto },
    if no-title { body } else [*#title.* #body],
  )
}
#let theorem = callout.with("Teoremă")
#let proof = callout.with("Demonstrație")
#let remark = callout.with("Observație")
#let remarks = callout.with("Observații")
#let warning = callout.with("Atenție")
#let example = callout.with("Exemplu")
#let definition = callout.with("Definiție")


// --- bit strings ------------------------------------------------------------
// --- boxed rows (shared layout) ----------------------------------------------

#let _inset-y = 4pt

// One boxed cell. Edges are fixed to cap-height/baseline, so every box has the
// same height and its bottom sits exactly `_inset-y` below the text baseline.
#let _cell(body, ..text-args) = box(
  stroke: 0.6pt,
  inset: (x: 5pt, y: _inset-y),
  text(top-edge: "cap-height", bottom-edge: "baseline", ..text-args, body),
)

// Lays out boxed cells with optional note rows above/below,
// baseline-aligned with the surrounding text.
#let _boxed-row(cells, over, under) = context {
  let n = cells.len()
  assert(over.len() <= n, message: "more `over` notes than boxes")
  assert(under.len() <= n, message: "more `under` notes than boxes")

  let gutter = 0.3em
  let has(notes) = notes.any(x => x != none)
  let pad(notes) = notes + (none,) * (n - notes.len())
  let note-cell(note) = if note == none { [] } else { text(size: 0.7em, note) }
  let row-height(notes) = notes
    .map(note-cell)
    .map(c => measure(c).height)
    .fold(0pt, calc.max)

  let shift = (
    _inset-y + if has(under) { row-height(under) + gutter } else { 0pt }
  )

  box(
    baseline: shift,
    grid(
      columns: (auto,) * n,
      column-gutter: 0em,
      row-gutter: gutter,
      align: center + horizon,
      ..if has(over) { pad(over).map(note-cell) } else { () },
      ..cells,
      ..if has(under) { pad(under).map(note-cell) } else { () },
    ),
  )
}

// ---------------------------------------------------------------

#let content-to-str(it) = {
  if type(it) == str { it } else if it.has("text") { it.text } else if it.has(
    "children",
  ) { it.children.map(content-to-str).join() } else { "" }
}

/// Bit string split into boxed groups. `groups` must sum to the number of bits.
#let bitstring(groups, over: (), under: (), body) = {
  let bits = content-to-str(body).clusters().filter(c => c.trim() != "")
  let total = groups.sum(default: 0)
  assert(
    total == bits.len(),
    message: "bitstring: groups sum to "
      + str(total)
      + " but there are "
      + str(bits.len())
      + " bits",
  )
  let cells = groups
    .enumerate()
    .map(((i, g)) => {
      let start = groups.slice(0, i).sum(default: 0)
      _cell(
        font: "New Computer Modern Mono",
        bits.slice(start, start + g).join(),
      )
    })
  _boxed-row(cells, over, under)
}

/// One box per word, with optional notes above/below.
#let boxed(words, over: (), under: ()) = _boxed-row(
  words.map(w => _cell(w)),
  over,
  under,
)


// cursed template workaround to make all-in-one possible while keeping each seminar note individually compile-able if desired
#let aio = sys.inputs.at("aio", default: "false") == "true"
#let base(doc) = {
  set text(
    lang: "ro",
    size: 12pt,
    font: "New Computer Modern",
  )
  set page(
    paper: "a4",
    header: none,
    numbering: "1 / 1",
  )
  show title: set align(center)
  doc
}
// children keep using `#show: conf`; it becomes a no-op in all-in-one mode
#let conf(doc) = if aio { doc } else { base(doc) }

#let blankpage() = context {
  set page(numbering: none, header: none)
  pagebreak()
  align(center + horizon, [
    #set text(weight: "regular", fill: colors.darkgray, size: sizes.subsection)
    #emph([This page has been intentionally left blank.])
  ])
  counter(page).update(i => i - 1)
}

#import "@preview/fletcher:0.5.8" as fletcher: diagram, edge, node, shapes
