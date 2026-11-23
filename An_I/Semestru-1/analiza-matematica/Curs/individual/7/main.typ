#import "/template.typ": *
#show: conf


#title[Curs 7: Calculul diferențial al funcțiilor de mai multe variabile]

= Derivate parțiale
Fie $A subset.eq RR^n, A eq.not emptyset, a in op("Int")(A), f:A->RR$

#definition()[
  Spunem că $f$ este *derivabilă parțial în raport cu variabila $x_k, k=overline(1\,n)$ în punctul $a$* dacă $exists$ și este finită
  $
    limits(lim)_(x->x_k) (f(a_1,dots,a_(k-1),x_k,a_(k+1),dots,a_n)-f(a_1,dots,a_n))/(x_k - a_k)
  $
  *notație:* $f'_x_k (a)$ sau $(partial f)/(partial x_k) (a)$
]

#remark[
  Când se derivează în raport cu $x_k$ celelate variabile $(x_1, dots x_(k-1), x_(k+1), dots, x_n)$ sunt considereate *constante*.
]

#definition[
  Spunem că $f$ derivabilă parțial în raport cu $x_k$ pe $A$ dacă ea este derivabilă parțial în raport cu $x_k$ în toate fiecare punct al $A$.
]

//TODO: Examples
*Exemple*

#remark[
  Dacă $exists f'_(x_k)(a) => f$ continuă în $a$ în raport cu $x_k$
]
#remark[
  Dacă $f$ admite derivate parțiale mărginite într-o vecinătate $V in V_a$ atunci ea este continuă în $a$.
]

#pagebreak()
= Derivate parțiale de ordin superior
Fie $f:A->RR, A subset.eq RR^n, A eq.not emptyset$
#definition[
  Dacă $f$ admite pe $f'_(x_k)$ și dacă $f'_(x_k)$ este derivabilă în raport cu $x_i$, atunci se definește derivata parțială de ordin II al lui $f$ în raport cu $x_k "și" x_i$, prin:
  $
    f''_(x_k x_i) = (f'_(x_k))'_(x_i)(x) = (partial^2 f)/(partial x_i partial x_k) = partial/(partial x_i)( (partial f(x))/(partial x_k) (x) )
  $
]

În anumite condiții avem:
$ f^((3))_(x^2_k x_i)(x)= (f''_(x_k)(x))'_(x_i) = (partial^3 f(x))/(partial x_i partial x^2_k) $ derivată mixtă de ordin III, în raport cu $x_k$ de 2 ori și în raport cu $x_i$
