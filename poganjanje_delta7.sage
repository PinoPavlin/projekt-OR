# ============================================================
# SISTEMATICNO ISKANJE ZA DELTA = 7
# Zagon iz KORENA repozitorija:  sage poganjanje_delta7.sage
# ============================================================
load("koda/glavni_program.sage")

DELTA = 7

alfe = [0.001, 0.01, 0.05, 0.1,
        0.2, 0.3, 0.4, 0.5,
        0.6, 0.7, 0.8, 0.9, 0.99]

for n in range(13, 25):
    analiza_in_risanje(n, DELTA, alfe)
