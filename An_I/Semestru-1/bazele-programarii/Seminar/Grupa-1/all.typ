#import "/template.typ": *
#show: base

#title[Seminar Grupa C11 BPC]

#divider()
#outline(
  depth: 2,
)
#divider()
#for n in range(1, 6) {
  pagebreak(weak: true)
  [
    #set heading(offset: 1)
    #show title: it => heading(level: 1, offset: 0, it.body)  // child titles become level 1
    #include "individual/" + str(n) + "/main.typ"
  ]
}
