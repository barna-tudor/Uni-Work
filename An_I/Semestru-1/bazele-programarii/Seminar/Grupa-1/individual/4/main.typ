#import "/template.typ": *
#show: conf
#title[Pregătire pt. primul parțial]

= Operații logice pe biți.
#figure(
  caption: "Tabelele de adevăr ale operațiilor pe biți",
  numbering: none,
)[
  #table(
    align: center + horizon,
    columns: 6,
    stroke: none,
    table.header(
      [A],
      [B],
      [$A dot.op B$\ (AND)],
      [$A + B$\ (OR)],
      [$A xor B$\ (XOR)],
      [$overline(A xor B)$\ (XNOR / XAND)],
    ),
    table.vline(x: 2, stroke: 1.6pt),
    table.hline(y: 1, stroke: 1pt),
    [0], [0], [0], [0], [0], [1],
    [0], [1], [0], [1], [1], [0],
    [1], [0], [0], [1], [1], [0],
    [1], [1], [1], [1], [0], [1],
  )
]
#callout("Regulile De'Morgan")[
  $
    overline(A+B)= overline(A) dot.op overline(B)\
    "NOT(A OR B) = NOT(A) AND NOT(B)"
  $
  $
    overline(A dot.op B)= overline(A) + overline(B)\
    "NOT(A AND B) = NOT(A) OR NOT(B)"
  $
]
= Proprietățile algoritmului
+ *Generalitate* -- "Un algoritm trebuie să rezolve o clasă de probleme, nu doar un caz particular"
+ *Unicitate / Determinism* -- Same input $->$ Same output
+ *Finitudine / Finitate* -- număr finit de pași.
+ *Claritate*
+ *Eficiență*
+ *Corectitudine*
