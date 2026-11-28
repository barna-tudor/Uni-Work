#import "/template.typ": *
#show: conf

#title[Seminar 9: Ciclul Instrucțiunii]

- instucțiunea are 2 câmpuri:
  - Codul Operației - (opcode) -- specifică operația care se va executa
  - Operanzii -- sursa, respectiv destinația, instrucțiunii

= Etapele Instrucțiunii
+ Fetch:
  - Aduce instrucțiunea din memorie de la adresa dată de registrul *PC* și o depune în registrul instrucțiunii *IR*
  - Divizarea în sub-etape:
    + MAR $arrow.l$ PC
    + PC $arrow.l$ PC + 1
    + MAR $arrow.l$ Mem[MAR]
    + IR $arrow.l$ MDR
+ Decode:
  - Identifică operația ce va avea loc și sunt stabiliți registrii sursă și destinație
+ Evaluate Address:
  - În cazul Instrucțiunilor cu operand în memorie, este calculată adresa acestuia
+ Fetch operands:
  - Sunt determinați operanzii sursă pentru execuția instrucțiunilor
+ Execute:
  - Se execută operația codificată în instrucțiune
+ Store Results:
  - Scrie rezultatul instrucțiunii în destinația corespunzătoare (în registru sau în memorie)

//TODO FIGURE (DIN CAIET)

= Tipuri de instrucțiuni
+ Operaționale:
  - procesarea datelor aritmetico-logice
// schema
+ Instrucțiuni de transfer date:
// schema
+ De Control:
// schema
