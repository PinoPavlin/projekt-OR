# ============================================================
# SISTEMATICNO ISKANJE ZA DELTA = 7
# Zagon iz KORENA repozitorija:  sage poganjanje_delta7.sage
# ============================================================
load("koda/glavni_program.sage")

DELTA = 7

alfe = [0.001, 0.01, 0.02, 0.03, 0.04,
        0.05, 0.06, 0.07, 0.08, 0.09,
        0.1, 0.15, 0.2, 0.25, 0.3,
        0.35, 0.4, 0.45, 0.5, 0.55,
        0.6, 0.65, 0.7, 0.75, 0.8,
        0.85, 0.9, 0.95, 0.99]

# Zacnemo pri n = 2*DELTA - 1 = 13. Najprej majhen razpon, nato ga postopoma povecujemo.
#for n in range(13, 19):
#    analiza_in_risanje(n, DELTA, alfe)

for n in range(19, 24):
    analiza_in_risanje(n, DELTA, alfe)

# Casi iskanja (dopolni, ko jih izmeris):
# n = 19 | Skupni čas iskanja za vse alfe: 8.87 sekund
# n = 20 | Skupni čas iskanja za vse alfe: 25.49 sekund
# n = 21 | Skupni čas iskanja za vse alfe: 71.92 sekund
# n = 22 | Skupni čas iskanja za vse alfe: 246.78 sekund
# n = 23 | Skupni čas iskanja za vse alfe: 798.53 sekund
