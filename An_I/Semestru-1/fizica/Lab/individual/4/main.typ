#import "/template.typ": *
#show: conf
#set page(flipped: true)

// ---------- Date de intrare ----------
#let sigma2 = 0.0728  // N/m, apă (referință)
#let rho1 = 789       // kg/m³, alcool
#let rho2 = 998       // kg/m³, apă

// (n1, n2)
#let data = (
  (30, 14),
  (30, 15),
  (29, 19),
)

// ---------- Calcule ----------
#let sigma1 = data.map(((n1, n2)) => sigma2 * rho1 / rho2 * n2 / n1)
#let N = sigma1.len()
#let mean = sigma1.sum() / N
#let dev = sigma1.map(s => s - mean)
#let delta = dev.map(calc.abs).sum() / N
#let eps = sigma1.map(it => { delta / it * 100 })
#let fmt(x, d: 2) = str(calc.round(x, digits: d))
#let nr = N + 1

// ---------- Document ----------
#align(center, table(
  inset: 10pt,
  columns: 8,
  align: center + horizon,
  table.header(
    [Nr. crt.],
    [$n_1$],
    [$n_2$],
    [$display(sigma_1 = sigma_2 dot rho_1/rho_2 dot n_2/n_1)$ ($"N"/"m"$)],
    [$display(overline(sigma)_1 = (sum_i sigma_(1i))/N)$ ($"N"/"m"$)],
    [$display(Delta_i = sigma_1 - overline(sigma)_1)$ ($"N"/"m"$)],
    [$display(Delta = (sum_i |Delta_i|)/N)$ ($"N"/"m"$)],
    [$display(epsilon = Delta/overline(sigma)_1)$ (%)],
  ),
  ..for (i, ((n1, n2), s, d)) in data.zip(sigma1, dev).enumerate() {
    (
      [#(i + 1)],
      [#n1],
      [#n2],
      [#fmt(s)],
      ..if i == 0 {
        (
          table.cell(rowspan: N, fmt(mean)),
        )
      },
      [#fmt(d)],
      ..if i == 0 {
        (
          table.cell(rowspan: N, fmt(delta)),
        )
      },
      [#fmt(eps.at(i), d: 2)],
    )
  },
))

#v(1em)
*Rezultat final:* $sigma_1 = overline(sigma)_1 plus.minus Delta = #fmt(mean) plus.minus #fmt(delta) " N/m"$,
