# ============================================================
# SISTEMATICNO ISKANJE ZA DELTA = 6 -- VEC JEDER
# Zagon iz KORENA repozitorija:  sage poganjanje_delta6_vzporedno.sage
# ============================================================
load("koda/glavni_program.sage")
load("koda/vzporedno.sage")

DELTA = 6
PROCESI = 10     # racunalnik ima 12 jeder; 2 pustimo prosti za Windows

alfe = [0.001, 0.01, 0.02, 0.03, 0.04,
        0.05, 0.06, 0.07, 0.08, 0.09,
        0.1, 0.15, 0.2, 0.25, 0.3,
        0.35, 0.4, 0.45, 0.5, 0.55,
        0.6, 0.65, 0.7, 0.75, 0.8,
        0.85, 0.9, 0.95, 0.99]

# n = 21 do 23 najprej; nato razpon povecamo (npr. range(24, 26)).
for n in range(27, 28):
    analiza_in_risanje_vzporedno(n, DELTA, alfe, PROCESI)


# n = 21 | Skupni čas iskanja za vse alfe: 21.63 sekund
# n = 22 | Skupni čas iskanja za vse alfe: 64.03 sekund
# n = 23 | Skupni čas iskanja za vse alfe: 183.60 sekund
# n = 24 | Skupni čas iskanja za vse alfe: 515.46 sekund
# n = 25 | Skupni čas iskanja za vse alfe: 1286.10 sekund
# n = 26 | Skupni čas iskanja za vse alfe: 4007.34 sekund
# 
