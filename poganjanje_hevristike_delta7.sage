# ============================================================
# HEVRISTICNO ISKANJE ZA DELTA = 7
# Zagon iz KORENA repozitorija:  sage poganjanje_hevristike_delta7.sage
# ============================================================
load('koda/sombor.sage')
load('koda/hevristika.sage')

delta = 7
ponovitve = 300
koraki = 1000

alfe = [0.001, 0.01, 0.02, 0.03, 0.04,
        0.05, 0.06, 0.07, 0.08, 0.09,
        0.1, 0.15, 0.2, 0.25, 0.3,
        0.35, 0.4, 0.45, 0.5, 0.55,
        0.6, 0.65, 0.7, 0.75, 0.8,
        0.85, 0.9, 0.95, 0.99]

# n = 23 je za PREVERJANJE (rezultat mora ustrezati sistematicnemu iskanju),
# vecji n so prava heuristicna iskanja.
for n in [23, 30, 40, 50, 60, 70, 100]:
    analiza_hevristike(n, delta, alfe, ponovitve, koraki)