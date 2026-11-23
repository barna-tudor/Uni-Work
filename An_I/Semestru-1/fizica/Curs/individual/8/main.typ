
#import "/template.typ": *
#show: conf
#set math.equation(numbering: "(1)")
#title[Curs 7: continuarea cursului 6]

= Flux al câmpului electric

Este o mărime fizică scalară definită ca produsul scalar dintre doi vectori, intensitate și al planului.

Introducem definiția fluxului, în primă instanță în formă primară (cazul cel mai simplu) al unei suprafețe plane, de exemplu un disc, și al unui câmp electric uniform (de intensitate constantă).

$
  Phi = arrow(E)dot.op arrow(S) cos(theta) "măsurat în" "V"/"m"
$

Introducem conceptul de suprafață orientată: unei suprafețe îi atașăm un vector. Ca orice vector, este caracterizat de cele 4 proprietăți:
- origine: aleasă de pilde în centrul discului
- direcție: $perp$ pe planul suprafeței
- sens: regula burghiului drept (right-hand-rule, vezi figura 1)
- modul: aria suprafeței

#remark[\
  Fluxul depinde de intensitate, de suprafață, dar și de orientarea acestora.
]

Dorim să calculăm fluxul unui câmp electric nu neapărat uniform, și al unei suprafețe nu neapărat plane. Atunci suntem nevoiți să împărțim acea suprafață într-o infinitate de suprafețe elementare $dif S$.

Atunci, fluxul electric elementar caracteristic acestor suprafețe elementare este:
$
  dif Phi = arrow(E) dot.op dif arrow(S)
$

Pentru aflarea fluxului electric total pe o suprafață oarecare, trebuie însumate contribuțiile acesea elementare pe întreaga suprafață:

$
  Phi_("total") = integral_sum arrow(E) dif arrow(S)
$
(Integrală de suprafață)
#pagebreak()
= Legea lui Gauss
Pentru câmpul electric Legea lui Gauss este în fapt legea fundamentală în electrostatică (fenomene electrice generate de sarcini în repaus).

În cele ce urmează deducem Legea lui Gauss pentru un caz particular care să asigure o simetrie avansată a problemei și care să permită evaluarea cu ușurință a fluxului electric (a integralei anterioare de suprafață).

Considerăm o suprafață închisă sferică, o singură sarcină punctiforma $+Q$ generatoare de câmp. plasată în centrul sferei și o suprafață $dif S$ cu un vector atașat $dif arrow(S) perp$ pe suprafață.

#remark[
  Pentru suprafețe închise, convenția este că vectorii suprafață _ies_ din suprafață.
]

#figure()[
  TODO:
]

În acest caz de simetrie ridicată, vectorul intensitate al câmpului electric este coliniar cu vectorul elementar $d arrow(S) (theta = 0)$.
Atunci:
$
  dif Phi = arrow(E) dot.op dif arrow(S) = E dot.op dif S cos(0)= (K Q dif S)/(r^2)
$
Prin urmare pentru calcului fluxului electric total, pe coaja sferică $Sigma$ integrăm fluxul electric elementar:
$
  Phi_("total") = integral.cont_Sigma (K Q)/(r^2) dif S = (K Q)/(r^2) integral.cont_Sigma dif S = (K Q)/(r^2) S_"total" = (K Q)/(cancel(r^2)) dot.op 4 pi cancel(r^2) =\
  = 1/(cancel(4pi) epsilon_0)dot.op Q dot.op cancel(4pi) = Q/epsilon_0
$
($integral.cont =$ Integrală pe o curbă închisă.)

Prin generalizarea acestui rezultat putem scrie:
$
  Phi_"total" = Phi_Sigma = Q_"interior"/ epsilon_0
$
unde $Q_"interior" = sum_i Q_i, "interior"$, $epsilon_0 =$ permitivitatea electrică a vidului

#remarks[
  - Legea lui Gauss este o lege deterministă în care în stânga ai efectul, iar in dreapta, cauza generatoare.
  - La fluxul electric total pe o suprafață *închisă* participă doar sarcina din *interiorul* acesteia. (Cele exterioare generează perechi de vectori cu sens opus $->$ se anulează)
]
#pagebreak()
= Condensatorul plan
- un dispozitiv electric format din 2 plăci metalice plane ("armături"), paralele, care înmagazinează uniform distribuit sarcina electrică $+Q$ și, respectiv $-Q$ ($sigma = (dif Q) / (dif S)$ constant)
- în interiorul acestui condensator apare un câmp electric constant $E$ pe care dorim să-l determinăm folosind legea lui Gauss
  - alegem ca suprafață gaussiană un cilindru (fig. 4)
  - aplicăm legea lui Gauss pe această suprafață $Sigma$
  - $
      Phi_Sigma = Q_"interior"/epsilon_0
    $
  - explicităm $ Phi_Sigma = Phi_b_1 + Phi_b_2 + Phi_"lateral" = 0 + E dot.op s + $
  - $Q_"interior"=sigma dot.op s$ . Deoarece $sigma$ constant $->sigma = Q/S -> Q_"interior"=(Q s)/S$, S=suprafața armăturii
  - $=>$ $
      E cancel(s)=(Q cancel(s))/(S epsilon_0) = sigma/epsilon_0
    $
- $=>$ Câmp electric uniform, cu linii de câmp uniform distribuite și paralele, $perp$ pe armături.

- $"Tensiunea dintre armături:" U = V_1 - V_2$
- în continuare folosim expresia matematică de legătură între intensitatea câmpului electric și potențialul câmpului în forma infinitezimală dedusă anterior. $ dif V = - arrow(E) dif arrow(r) $
