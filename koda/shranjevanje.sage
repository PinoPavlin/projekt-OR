# ============================================================
# SHRANJEVANJE REZULTATOV V CSV
# ============================================================

import csv
import os
import ast

STOLPCI = ["n", "delta", "alpha", "max_indeks", "stevilo_ekstremalnih",
           "stopnje_vozlišč", "stevilo_dreves", "stevilo_razredov",
           "stevilo_ekstremalnih_razredov", "ekstremalni_razredi",
           "hipoteza", "cas_sekund", "cas_generiranja", "cas_iskanja"]


def pripravi_vrstico(n, delta, alpha, najvecji_indeks, najboljsa_drevesa,
                     cas_sekund, stevilo_dreves, stevilo_razredov):
    stopnje = []
    razredi = set()
    hipoteza = True

    for G in najboljsa_drevesa:
        stopnje.append(sorted(G.degree(), reverse=True))
        razredi.add(stopnje_na_povezavah(G))
        if not preveri_hipotezo(G, delta):
            hipoteza = False

    return [n, delta, str(alpha), float(najvecji_indeks),
            len(najboljsa_drevesa), str(stopnje), stevilo_dreves,
            stevilo_razredov, len(razredi), str(sorted(razredi)),
            hipoteza, float(cas_sekund), '', '']


def shrani_v_zgodovino(vrstica):
    mapa = "rezultati/tabele"
    os.makedirs(mapa, exist_ok=True)
    # Novo ime, da ne spremenimo obstojece tabele s starimi stolpci.
    datoteka = os.path.join(mapa, "zgodovina.csv")
    obstaja = os.path.isfile(datoteka)
    with open(datoteka, "a", newline="", encoding="utf-8") as f:
        pisec = csv.writer(f)
        if not obstaja:
            pisec.writerow(STOLPCI)
        pisec.writerow(vrstica)


def shrani_aktualne_rezultate(vrstice):
    mapa = "rezultati/tabele"
    os.makedirs(mapa, exist_ok=True)
    datoteka = os.path.join(mapa, "rezultati.csv")
    podatki = {}

    if os.path.isfile(datoteka):
        with open(datoteka, newline="", encoding="utf-8") as f:
            for r in csv.DictReader(f):
                podatki[(int(r['n']), int(r['delta']), float(r['alpha']))] = r

    for vrstica in vrstice:
        r = dict(zip(STOLPCI, vrstica))
        kljuc = (int(r['n']), int(r['delta']), float(r['alpha']))
        podatki[kljuc] = r

    with open(datoteka, "w", newline="", encoding="utf-8") as f:
        pisec = csv.DictWriter(f, fieldnames=STOLPCI)
        pisec.writeheader()
        for kljuc in sorted(podatki):
            pisec.writerow(podatki[kljuc])


def shrani_aktualni_rezultat(vrstica):
    shrani_aktualne_rezultate([vrstica])


def uvozi_stare_rezultate(delta, n_vrednosti):
    """Prebere ze izracunane CSV-je. Ne generira dreves."""
    vrstice = []
    for n in n_vrednosti:
        pot = f"rezultati/razsirjena/delta{delta}/n_{n}/rezultati.csv"
        if not os.path.isfile(pot):
            pot = f"rezultati/razsirjena/delta_{delta}/n_{n}/rezultati.csv"
        if not os.path.isfile(pot):
            print(f"n={n}: CSV manjka.")
            continue

        with open(pot, newline="", encoding="utf-8-sig") as f:
            for r in csv.DictReader(f):
                razredi = ast.literal_eval(r['ekstremalni_razredi'])
                stopnje = [stopnje_iz_razreda(k) for k in razredi]
                hipoteza = all(sum(d != 1 and d != delta for d in s) <= 1
                               for s in stopnje)
                # Stari cas je locen na generiranje in iskanje za alfo.
                # Skupnega casa novega postopka ne moremo rekonstruirati.
                vrstice.append([n, delta, r['alpha'], r['max_indeks'],
                    r['stevilo_ekstremalnih'], str(stopnje), r['stevilo_dreves'],
                    r['stevilo_razredov'], len(razredi), str(razredi), hipoteza,
                    '', r['cas_generiranja'], r['cas_iskanja']])
        print(f"n={n}: uvozeno.")

    if vrstice:
        shrani_aktualne_rezultate(vrstice)
