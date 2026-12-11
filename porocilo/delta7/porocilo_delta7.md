# Poročilo o delu: primer Δ = 7

## 1. Uporaba obstoječe kode in sistematično iskanje

Moja naloga je bila obravnava dreves z največjo stopnjo Δ = 7. Uporabil sem programske datoteke iz skupnega projekta. Prilagodil sem le zagonske datoteke (`poganjanje_delta7.sage`, `poganjanje_delta7_vzporedno.sage`, `poganjanje_hevristike_delta7.sage`), kodo v mapi `koda/` pa sem pustil nespremenjeno.

Sistematično iskanje z generiranjem vseh dreves sem izvedel za n = 13 do 25 za 29 vrednosti α med 0,001 in 0,99. Za vsak n in α je program poiskal ekstremalna drevesa, rezultate shranil v CSV in narisal drevesa. Do n = 23 sem uporabil običajno različico, pri n = 24 pa sem preizkusil obe različici. Za n = 24 in 25 sem nato uporabil vzporedno različico s 4 procesi. Njeno pravilnost sem preveril pri n = 21, kjer sta obe različici dali enake indekse in enako število ekstremalnih dreves pri vseh 29 vrednostih α.

Izčrpno iskanje je postalo hitro zahtevno: n = 24 je zahteval 2.668.141 dreves in malo več kot 20 minut , n = 25 pa 7.392.480 dreves in okoli 70 minut. Poskus za n = 26 se je po okoli 2 urah končal z napako, ker je eden od delovnih procesov umrl brez rezultata. Vzrok je pa bil omejen pomnilnik prenosnika (okoli 3,7 GB za WSL). Zato sem iskanje zaključil pri n = 25.

**Glavni rezultat:** pri vseh n od 13 do 25 in vseh 29 vrednostih α je ekstremalno drevo natanko eno, in v njem je največ eno vozlišče stopnje, ki ni 1 ali 7. Hipoteza torej drži pri vseh preverjenih primerih.

## 2. Hevristično iskanje

Za večji n sem uporabil pripravljeno hevristiko. Ta je naključno plezanje na vrh z več naključnimi začetki: iz naključnega drevesa premika liste ali cele veje in sprejme samo izboljšave. 

Hevristiko sem najprej preveril pri n = 24, kjer so izčrpni rezultati znani. Pri enem od preizkusov s 100 ponovitvami in 1000 koraki je pri 5 od 29 vrednosti α zgrešila optimum. V 10 neodvisnih zagonih je našla pravi optimum pri α = 0,08, 0,3 in 0,9 v vseh 10 zagonih, pri α = 0,04 in 0,85 pa v 8 od 10 zagonov.

V dodatnem preverjanju pri n = 24 se je hevristika pri 13 izbranih vrednostih α ujemala z vzporednim izčrpnim iskanjem. Pri vseh 13 vrednostih je našla enak indeks in enako zaporedje stopenj ekstremalnega drevesa. To potrjuje, da lahko hevristika pri primerno izbranih nastavitvah najde natančen rezultat, vendar to ne zagotavlja uspeha pri vseh vrednostih α in večjih n.

Pri večjih n je hevristika pogosto našla drevesa z dvema vozliščema, ki nista stopnje 1 ali 7 (`hipoteza = False`). Da bi ugotovil, ali gre za protiprimere, sem za vsak primer natančno izračunal najboljše drevo, ki hipotezo izpolnjuje. Pri n = 70 je takih dreves malo (enajst notranjih vozlišč stopnje 7 in eno stopnje 3), zato sem jih pregledal vse. V vseh primerih je bilo najboljše drevo z izpolnjeno hipotezo boljše od tistega, ki ga je našla hevristika. Na primer pri α = 0,6 je najboljše drevo z izpolnjeno hipotezo imelo indeks 766,026, hevristika pa je našla 761,592. Najdena drevesa z dvema posebnima vozliščema torej niso bila ekstremalna, ampak so bila rezultat zgrešenega optimuma.

Poskušal sem izboljšati hevristiko s spreminjanjem nastavitev:

- **300 ponovitev × 3000 korakov:** pri n = 70 je pri več vrednostih α obtičala v lokalnem maksimumu.
- **600 ponovitev × 3000 korakov:** pri α = 0,01 in 0,1 sem dobil enaki vrednosti kot pri 300 ponovitvah, torej več ponovitev ni pomagalo.
- **100 ponovitev × 6000 korakov:** pri α = 0,01 in 0,1 je našla natančno pravo vrednost (71,814 in 102,924). Pomagalo je torej število korakov, ne ponovitev.
- Končni zagon pri n = 70: s 100 ponovitev in 8000 koraki je vrnil `hipoteza = True` pri vseh α.
- n = 100: Pri 100 ponovitvah in 12.000 korakih je hevristika uspela izračunati samo prve tri vrednosti α, nato se je WSL sesul zaradi pomanjkanja pomnilnika. Pri α = 0,01 in 0,05 je našla drevesi, ki ne izpolnjujeta hipoteze. Zato sem tudi pri n = 100 natančno preveril najboljša drevesa znotraj razreda, ki hipotezo izpolnjuje. Pri α = 0,01, 0,05, 0,1 in 0,4 so bila ta drevesa boljša od rešitev, ki jih je našla hevristika. Pri α = 0,1 in 0,4 sem uporabil rezultate starejšega zagona s 8000 koraki. To kaže, da hevristika tudi pri n = 100 ni zanesljivo našla optimuma.

### Povzetek rezultatov hevrističnega iskanja

| n | Št. vrednosti α | Ponovitve | Koraki | Povp. št. pregledov | Povp. čas (s) | Največ št. najboljših dreves |
|---:|---:|---:|---:|---:|---:|---:|
| 24 | 13 | 300 | 3000 | 516.068 | 129,26 | 1 |
| 30 | 13 | 300 | 3000 | 525.884 | 172,45 | 1 |
| 40 | 13 | 300 | 3000 | 536.298 | 215,75 | 7 |
| 50 | 13 | 300 | 3000 | 543.866 | 247,70 | 13 |
| 60 | 13 | 300 | 3000 | 549.106 | 285,08 | 4 |
| 70 | 13 | 300 | 3000 | 553.841 | 320,19 | 3 |
| 70 | 7 | 600 | 3000 | 1.107.671 | 663,34 | 7 |
| 70 | 13 | 100 | 8000 | 477.694 | 273,92 | 9 |
| 100 | 8 | 100 | 8000 | 483.914 | 373,75 | 2 |
| 100 | 4 | 100 | 12000 | 718.904 | 588,55 | 4 |

*Pri n = 70 s 600 ponovitvami in pri n = 100 sta prikazana samo delno izvedena zagona, zato je število vrednosti α manjše od 13.*

*Povprečno število pregledov in povprečni čas sta izračunana glede na število dejansko izvedenih vrednosti α. Zadnji stolpec prikazuje največje število medsebojno neizomorfnih najboljših dreves, najdenih pri eni vrednosti α.*

 Rezultate sem sproti beležil v `log_hevristika7.txt`.

## 3. Ugotovitve

Protiprimera hipoteze nisem našel. Vsi primeri `hipoteza = False` pri hevristiki so bili posledica tega, da iskanje ni našlo optimuma, ne ekstremalnih dreves z dvema posebnima vozliščema. Hevristika pri večjem n ni zanesljiva: obtiči v lokalnih maksimumih, več ponovitev ne pomaga, več korakov pa pomaga le delno. Zato njenih rezultatov pri n > 25 ne obravnavam kot dokaz za ali proti hipotezi, ampak kot najboljše najdene rešitve.

Glavni omejitvi sta bili računska zahtevnost izčrpnega iskanja in omejen pomnilnik ter zanesljivost hevristike. Za velike n bi bilo morda smiselno preizkusiti simulirano ožarjanje, saj bi lahko sprejemanje nekaterih slabših premikov pomagalo pri izhodu iz lokalnih maksimumov.