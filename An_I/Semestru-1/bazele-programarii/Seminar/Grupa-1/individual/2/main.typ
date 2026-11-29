#import "/template.typ": *
#show: conf
#title[Seminar 2]
== Formulele unui sistem ponderat
+ $upright(N) = overline(upright(X)_(n-1)upright(X)_(n-2)dots upright(X)_0)$
+ $upright(N)= sum_(i=0)^(n-1) x_i b^i$

=== Exemple
$0001011101110000_((2)) = 0upright(x)1770 = 1770_((16))$

$"0xA97B"=scripts(limits(1010)_"A" space limits(1001)_"9" space limits(0111)_"F" space limits(1011)_"B")_((2))$

== Reprezentarea numerelor cu semn

#labeled-numbered-list[3 fome:][Semn și magnitudine (Cod Direct - CD)][Complement față de 1 (Cod Invers - CI)][Complement față de 2 (Cod Complementar - C2)]

Indiferent de reprezentare, bitul de semn este 0 pentru numerele pozitive, 1 pentru cele negative.

Pentru evitarea ambiguității este important să se stabilească de la început numărul de biți pe care se face reprezentarea.

=== Semn și magnitudine
Valoarea absolută pe n-1 biți, iar bitul de semn este cel mai significativ bit.
Exemple:
- 47 pe 8 biți:\
  $101111 ->$ #bitstring(
    (1, 7),
    [00101111],
    under: ("semn", "valoare absolută"),
  )
- 147 pe 8 biți \
  $10010011 ->$ nu încape în $8-1=7$ biți, schimbăm în 12:
  #bitstring((1, 11), [000001001011], under: ("semn", "valoare"))

=== Complement față de 1
+ Dacă numărul este pozitiv, la fel ca înainte.
+ Dacă este negativ, atunci se complementează pozițiile binare ale valorii absolute, *inclusiv bitul de semn*.

Exemple:
- 271 pe 16 biți:0000000100001111
- -273 pe 16 biți:
  + 273 = #bitstring((1, 15), [0000000100010001])
  + Se complementează: #bitstring((1, 15), [1111111011101110])

=== Complement față de 2
+ Numerele pozitive, la fel ca în CD
+ Negative: $C_2=C_1+1$
#pagebreak()
Exemplu: -268 pe 16 biți:\
+ $268 = 256+8+4 = #bitstring((1, 15), [0000000100001100])$
+ Complement $= #bitstring((1, 15), [1111111011110011])$
+ $C_1+1= #bitstring((1, 15), [1111111011110100])$

#remark[$C_2 in [-2^(n-1), 2^(n-1)-1]$ unde $n$ este numărul de biți disponibili.]
