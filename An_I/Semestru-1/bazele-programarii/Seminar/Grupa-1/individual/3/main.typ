#import "/template.typ": *
#show: conf
#title[Seminar 3: Virgula Flotantă, formatul IEEE-754]

- #labeled-list(
    "Este folosită pentru reprezentarea",
  )[Valorilor foarte mari][Valorilor foarte mici][numerelor cu parte fracționară]

- Reprezintă o formă de codificare (encoding)
#divider()
Pentru reprezentare, numărul este adus la o formă standard:
- o parte strict subunitară $->$ mantissa
- care se înmulțește cu o putere a lui 2 $->$ exponentul
$
  A = (-1)^"semn" dot.op 2^("exp"-(2^(n-1)-1)) dot.op 1."fracție"""_((2))
$
unde $n=$ nr. de biți pentru reprezentare, semn = 0 pentru pozitive, 1 pt negative\
- Pentru precizia simplă $->2^("caracteristică"-127)$
- Pentru precizie dublă $-> 2^("cara." - 1023)$
#divider()
Standardul definește 3 formate:\
+ Scurt (simplă precizie): 32 biți:\
  #boxed(
    ("semn", "caracteristică", "fracție"),
    under: ("1 bit", "7 biți", "24 biți"),
  )

+ Lung (dublă precizie): 64 biți:\
  #boxed(
    ("semn", "caracteristică", "fracție"),
    under: ("1 bit", "11 biți", "52 biți"),
  )

+ Temporar (precizie extinsă): 80 biți:\
  #boxed(
    ("semn", "caracteristică", "fracție"),
    under: ("1 bit", "24 biți", "55 biți"),
  )

#pagebreak()
= Procesul de transformare din baza 10
+
