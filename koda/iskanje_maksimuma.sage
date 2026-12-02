# ============================================================
# ISKANJE NAJVECJEGA SOMBORJEVEGA INDEKSA
# ============================================================

import time
from math import fsum


def poisci_maksimume(n, delta, alfa_vrednosti):
    """Enkrat generira drevesa in poisce maksimume za vse alfe."""

    alfe = [float(a) for a in alfa_vrednosti]
    if not alfe or any(not 0 < a < 1 for a in alfe):
        raise ValueError("Alfe morajo biti iz intervala (0, 1).")
    if len(set(alfe)) != len(alfe):
        raise ValueError("Alfe se ne smejo ponavljati.")

    maksimumi = [float('-inf') for a in alfe]
    najboljsa = [[] for a in alfe]
    razredi = {}
    stevilo_dreves = 0
    toleranca = 1e-10
    zacetek = time.perf_counter()

    # Prispevke posameznih parov izracunamo vnaprej.
    utezi = []
    for a in alfe:
        utezi.append({(i, j): float(i*i + j*j)**a
                      for i in range(1, delta+1)
                      for j in range(i, delta+1)})

    # Drevesa generiramo samo enkrat.
    for G in generiraj_drevesa(n, delta):
        stevilo_dreves += 1
        razred = stopnje_na_povezavah(G)

        # Drevesa istega razreda imajo enake indekse.
        if razred not in razredi:
            razredi[razred] = [fsum(u[par] for par in razred)
                               for u in utezi]

        indeksi = razredi[razred]

        for i, indeks in enumerate(indeksi):
            if indeks > maksimumi[i]:
                maksimumi[i] = indeks
                # Obdrzimo le drevesa dovolj blizu novemu maksimumu.
                najboljsa[i] = [(v, T) for v, T in najboljsa[i]
                                if indeks - v <= toleranca]

            if maksimumi[i] - indeks <= toleranca:
                najboljsa[i].append((indeks, G))

    if stevilo_dreves == 0:
        raise ValueError("Ni ustreznih dreves.")

    cas = time.perf_counter() - zacetek
    drevesa = [[G for indeks, G in seznam] for seznam in najboljsa]
    return maksimumi, drevesa, stevilo_dreves, len(razredi), cas


def poisci_maksimum(n, delta, alpha):
    """Ohranimo tudi prvotno funkcijo za eno alfo."""
    maksimumi, drevesa, _, _, _ = poisci_maksimume(n, delta, [alpha])
    return maksimumi[0], drevesa[0]
