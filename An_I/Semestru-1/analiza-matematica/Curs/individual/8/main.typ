#import "/template.typ": *
#show: conf


#title[Curs 8: Calculul diferențial al funcțiilor de mai multe variabile]

= Derivate parțiale
Fie $A subset.eq RR^n, A eq.not emptyset, a in op("Int")(A), f:A->RR$

#definition[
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

*Exemplu*

// TODO:

#theorem[(Schwartz)\
  Fie $f:A->RR, A subset.eq RR^n, a in op("Int")(A)$

  Dacă $f$ admite derivate parțiale mixte de ordin 2 în raport cu $x_k$ și $x_i$ într-o vecinătate $V in V_a$ și dacă acestea sunt continue în a, atunci:
  $
    f''_(x_k x_i) (a) = f''_(x_i x_k) (a)
  $
]
#pagebreak()
= Derivarea funcțiilor compuse

#theorem(position: "first")[
  Fie $A subset.eq RR^n$ o mulțime _deschisă_, $f:A->RR$ o funcție care admite derivate parțiale de ordin 1 continue pe A, și $u_1,u_2,dots,u_n:I->RR$ funcții derivabile pe intervalul $I subset.eq RR$, cu $f(u_1(x), u_2(x),dots,u_n (x)) in A$

  Atunci, funcția compusă $F:I->RR, F(x) = f(u_1(x), u_2(x),dots,u_n (x))$ verifică
  $
    F'(x)=f'_(u_1)(u_1,dots,u_n) dot.op u'_1_x + f'_(u_2)(u_1,dots,u_n) dot.op u'_2_x + dots f'_(u_n)(u_1,dots,u_n) dot.op u'_n_x
  $
]
#remark(position: "last")[\
  Relația are loc și în cazul când funcțiile $u_1, u_2, dots, u_n$ sunt funcții de $m$ variabile $x_1,dots,x_m$:
  $
    F(x_1,dots,x_m)=f(u_1(x_1,dots,x_m), u_2(x_1,dots,x_m),dots,u_n (x_1,dots,x_m))
  $
  $
    F'_x_k (x_1, dots, x_m) = limits(sum)_(i=1)^n (partial f)/(partial u_i) dot.op (partial u_i)/(partial x_k), k=overline(1\,m)
  $
]
*Exemple* // TODO

#pagebreak()
= Identitatea lui Euler pentru funcții omogene.

Fie $A subset.eq RR^n$ cu proprietatea:
$forall x in A, t>0 : t dot.op x in A$

#definition[
  O functie $f:A->RR$ se numește omogenă de grad $p in RR$ dacă:
  $
    f(t dot.op x)=t^p dot.op f(x), forall x in A
  $
]
#callout("Proprietate")[
  Dacă $f$ admite derivate parțiale de ordin 1, continue pe $A$ și dacă $f$ este omogenă de grad $p$, atunci are loc identitatea lui Euler:
  $
    limits(sum)_(k=1)^n x_k dot.op f'_x_k (x) = p dot.op f(x), forall x in A
  $
]
*Exemplu* // TODO

#pagebreak()
= Derivata după o direcție

#definition[\
  Numim dreaptă care trece prin $a in RR^n$ și are direcția $s, "cu" norm(s)=1$, mulțimea
  $
    {x in RR^n | x = a + t dot.op s, t in RR}
  $
  Numim semidreapta de origine $a$ și direcție $s$ mulțimea
  $
    {x in RR^n | x = a + t dot.op s, t gt.eq 0}
  $
  Numim segment cu capetele în $a, b in RR^n$ mulțimea
  $
    {x in RR^n | x = a + t dot.op (b - a), t in [0, 1]}
  $
]

#definition[
  Fie $A subset.eq RR^n, a in op("Int")(A) "și" s in RR^n "cu" norm(s)=1$. Spunem că $f:A->RR$ este derivabilă pe direcția $s$ în punctul $a$ dacă:
  $exists$ și este finită:
  $
    limits(lim)_(t->0) (f(a+t dot.op s) - f(a))/(t)
  $
  Valoarea limitei se notează cu $display((dif f)/(dif s) (a))$ și se numește derivata pe direcția $s$ în $a$.
]

#theorem[
  Dacă $f: A -> RR, A subset.eq RR^n$, are derivate parțiale de ordin 1 continue într-o vecinătate a punctului $a in op("Int")(A)$, atunci ea este derivabilă după o direcție $s=(s_1,s_2,dots,s_n) subset RR^n, norm(s)=1$:
  $
    (dif f)/(dif s)(a)= limits(sum)_(i=1)^n f'_(x_i) dot.op s_i
  $
]

*exemplu* //TODO
