# ============================================================
# SISTEMATICNO ISKANJE ZA DELTA = 6
# Zagon iz KORENA repozitorija:  sage poganjanje_delta6.sage
# ============================================================
load("koda/glavni_program.sage")

DELTA = 6

alfe = [0.001, 0.01, 0.02, 0.03, 0.04,
        0.05, 0.06, 0.07, 0.08, 0.09,
        0.1, 0.15, 0.2, 0.25, 0.3,
        0.35, 0.4, 0.45, 0.5, 0.55,
        0.6, 0.65, 0.7, 0.75, 0.8,
        0.85, 0.9, 0.95, 0.99]

# Zacnemo pri n = 2*DELTA - 1 = 11. Najprej manjsi razpon (do 20), nato ga postopoma povecujemo.
for n in range(24, 25):
    analiza_in_risanje(n, DELTA, alfe)

# n = 19 | Skupni čas iskanja za vse alfe: 12.11 sekund
# n = 20 | Skupni čas iskanja za vse alfe: 32.69 sekund
# n = 21 | Skupni čas iskanja za vse alfe: 93.98 sekund
# n = 22 | Skupni čas iskanja za vse alfe: 285.91 sekund
# n = 23 | Skupni čas iskanja za vse alfe: 724.75 sekund
# n = 24 | Skupni čas iskanja za vse alfe: 2173.41 sekund
# 
# 