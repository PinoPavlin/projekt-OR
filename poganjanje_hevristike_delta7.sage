# ============================================================
# HEVRISTICNO ISKANJE ZA DELTA = 7
# Zagon iz KORENA repozitorija:  sage poganjanje_hevristike_delta7.sage
# ============================================================
load('koda/sombor.sage')
load('koda/hevristika.sage')

delta = 7
ponovitve = 100
# pri n = 70 sem rabil povečati, ker ni bilo prav
# povečava ni imela učinka
koraki = 12000
# preveril če bolj pomaga število korakov
# 8000 je bilo dovollj za 70
# za 12000 še vedno ne dela za 100,

alfe = [0.001, 0.01, 0.05, 0.1,
        0.2, 0.3, 0.4, 0.5,
        0.6, 0.7, 0.8, 0.9, 0.99]

# n = 23 je za PREVERJANJE (rezultat mora ustrezati sistematicnemu iskanju),
# vecji n so prava heuristicna iskanja.
for n in [100]:
    analiza_hevristike(n, delta, alfe, ponovitve, koraki)
