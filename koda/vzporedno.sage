# ============================================================
# VZPOREDNO ISKANJE NAJVECJEGA INDEKSA (vec jeder)
# Nova datoteka: obstojece datoteke v koda/ se NE spreminjajo.
# Princip: geng razdeli drevesa na "mod" delov (res/mod); vsak del
# obdela svoj proces, na koncu se maksimumi in ekstremalna drevesa zdruzijo.
# ============================================================

import time
import sys
from math import fsum
from datetime import datetime


def _iskanje_dela(n, delta, alfe, res, mod):
    """Obdela en del dreves (geng ... res/mod). Vrne le preproste podatke
    (stevila, nizi), da jih je mogoce poslati nazaj v glavni proces."""
    toleranca = 1e-10
    utezi = [{(i, j): float(i*i + j*j)**a
              for i in range(1, delta+1)
              for j in range(i, delta+1)} for a in alfe]

    maksimumi = [float('-inf') for a in alfe]
    najboljsa = [[] for a in alfe]          # pari (indeks, graph6)
    razredi = {}
    stevilo = 0

    opcije = f"-c -D{delta} {n} {n-1}:{n-1} {res}/{mod}"
    for G in graphs.nauty_geng(opcije):
        if max(G.degree()) != delta:
            continue
        stevilo += 1
        razred = stopnje_na_povezavah(G)
        if razred not in razredi:
            razredi[razred] = [fsum(u[par] for par in razred) for u in utezi]
        indeksi = razredi[razred]

        for i, indeks in enumerate(indeksi):
            if indeks > maksimumi[i]:
                maksimumi[i] = indeks
                najboljsa[i] = [(v, g) for v, g in najboljsa[i]
                                if indeks - v <= toleranca]
            if maksimumi[i] - indeks <= toleranca:
                najboljsa[i].append((indeks, G.graph6_string()))

    return maksimumi, najboljsa, stevilo, list(razredi.keys())


def poisci_maksimume_vzporedno(n, delta, alfa_vrednosti, procesi=10, delov=None):
    """Enak rezultat kot poisci_maksimume (maksimumi, drevesa, stevilo,
    stevilo_razredov, cas), vendar na vec jedrih."""
    alfe = [float(a) for a in alfa_vrednosti]
    if not alfe or any(not 0 < a < 1 for a in alfe):
        raise ValueError("Alfe morajo biti iz intervala (0, 1).")
    if len(set(alfe)) != len(alfe):
        raise ValueError("Alfe se ne smejo ponavljati.")

    toleranca = 1e-10
    mod = int(delov) if delov else 8 * int(procesi)   # vec delov kot procesov
    zacetek = time.perf_counter()

    par = parallel(ncpus=int(procesi))(_iskanje_dela)
    naloge = [(int(n), int(delta), alfe, int(r), mod) for r in range(mod)]

    vsi = []
    for vhod, izhod in par(naloge):
        if not isinstance(izhod, tuple):
            raise RuntimeError(f"Del {vhod} ni vrnil rezultata: {izhod}")
        vsi.append(izhod)

    stevilo = sum(v[2] for v in vsi)
    if stevilo == 0:
        raise ValueError("Ni ustreznih dreves.")

    maksimumi = [max(v[0][i] for v in vsi) for i in range(len(alfe))]
    drevesa = []
    for i in range(len(alfe)):
        sez = []
        for v in vsi:
            for indeks, g6 in v[1][i]:
                if maksimumi[i] - indeks <= toleranca:
                    sez.append(Graph(g6))
        drevesa.append(sez)

    razredi = set()
    for v in vsi:
        razredi.update(v[3])

    cas = time.perf_counter() - zacetek
    return maksimumi, drevesa, stevilo, len(razredi), cas


def analiza_in_risanje_vzporedno(n, delta, alfa_vrednosti, procesi=10):
    """Enako kot analiza_in_risanje, le da iskanje poteka na vec jedrih."""
    print(datetime.now().strftime("%H:%M:%S"), flush=True)
    print(f"\n---------------\nn = {n}  (procesi: {procesi})\n---------------\n",
          flush=True)

    alfe = list(alfa_vrednosti)
    maksimumi, drevesa, stevilo, razredi, cas = poisci_maksimume_vzporedno(
        n, delta, alfe, procesi)

    rezultati = []
    vrstice = []
    print(f"Pregledanih dreves: {stevilo}")
    print(f"Število razredov: {razredi}")

    for i, alpha in enumerate(alfe):
        najvecji_indeks = maksimumi[i]
        najboljsa_drevesa = drevesa[i]

        vrstica = pripravi_vrstico(n, delta, alpha, najvecji_indeks,
                                   najboljsa_drevesa, cas, stevilo, razredi)
        vrstice.append(vrstica)
        shrani_v_zgodovino(vrstica)
        rezultati.append((alpha, najvecji_indeks, len(najboljsa_drevesa)))

        print(f"Alpha: {alpha:.3f}")
        print(f"Največji indeks: {najvecji_indeks}")
        print(f"Število ekstremalnih dreves: {len(najboljsa_drevesa)}")
        print(f"Hipoteza: {all(preveri_hipotezo(G, delta) for G in najboljsa_drevesa)}",
              flush=True)

    # Tabelo shranimo pred risanjem, da rezultatov ne izgubimo.
    shrani_aktualne_rezultate(vrstice)
    for i, alpha in enumerate(alfe):
        narisi_drevesa(n, delta, alpha, drevesa[i])

    print(f"n = {n} | Skupni čas iskanja za vse alfe: {cas:.2f} sekund",
          flush=True)
    return rezultati
