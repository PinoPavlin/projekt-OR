# ============================================================
# SISTEMATICNO ISKANJE ZA DELTA = 7 -- VEC JEDER
# Zagon iz KORENA repozitorija:  sage poganjanje_delta7_vzporedno.sage
# ============================================================
load("koda/glavni_program.sage")
load("koda/vzporedno.sage")

DELTA = 7
PROCESI = 4

alfe = [0.001, 0.01, 0.02, 0.03, 0.04,
        0.05, 0.06, 0.07, 0.08, 0.09,
        0.1, 0.15, 0.2, 0.25, 0.3,
        0.35, 0.4, 0.45, 0.5, 0.55,
        0.6, 0.65, 0.7, 0.75, 0.8,
        0.85, 0.9, 0.95, 0.99]

for n in range(25, 26):
    analiza_in_risanje_vzporedno(n, DELTA, alfe, PROCESI)

# n = 25 | Skupni cas iskanja za vse alfe: priblizno 23 minut
# n = 26 | se ni bilo izvedeno, ker premalo polnilnika na laptopu
