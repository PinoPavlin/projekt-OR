
# ============================================================
# SHRANJEVANJE REZULTATOV V CSV
# ============================================================

import csv
import os


# Stolpci v obeh datotekah
STOLPCI = [
    "n",
    "delta",
    "alpha",
    "max_indeks",
    "stevilo_ekstremalnih",
    "stopnje_vozlišč",
    "cas_sekund"
]


def pripravi_vrstico(
    n,
    delta,
    alpha,
    najvecji_indeks,
    najboljsa_drevesa,
    cas_sekund
):
    """
    Pripravi podatke za eno vrstico CSV datoteke.
    """

    stopnje = ""

    if najboljsa_drevesa:
        stopnje = str(
            sorted(najboljsa_drevesa[0].degree(), reverse=True)
        )

    return [
        n,
        delta,
        str(alpha),
        float(najvecji_indeks),
        len(najboljsa_drevesa),
        stopnje,
        float(cas_sekund)
    ]


def shrani_v_zgodovino(vrstica):
    """
    Vsak rezultat doda na konec datoteke zgodovina.csv.
    """

    mapa = "rezultati/tabele"
    os.makedirs(mapa, exist_ok=True)

    datoteka = os.path.join(mapa, "zgodovina.csv")
    obstaja = os.path.isfile(datoteka)

    with open(datoteka, "a", newline="", encoding="utf-8") as f:
        pisec = csv.writer(f)

        if not obstaja:
            pisec.writerow(STOLPCI)

        pisec.writerow(vrstica)


def shrani_aktualni_rezultat(vrstica):
    """
    Shrani aktualni rezultat.
    Ce kombinacija n, delta in alpha ze obstaja,
    staro vrstico zamenja z novo.
    """

    import csv
    import os

    mapa = "rezultati/tabele"
    os.makedirs(mapa, exist_ok=True)

    datoteka = os.path.join(mapa, "rezultati.csv")

    vrstice = []

    # Preberemo obstojece rezultate
    if os.path.isfile(datoteka):
        with open(datoteka, "r", newline="", encoding="utf-8") as f:
            bralec = csv.DictReader(f)
            vrstice = list(bralec)

    # Identifikator nove analize
    nov_kljuc = (
        str(vrstica[0]),
        str(vrstica[1]),
        float(vrstica[2])
    )

    # Odstranimo morebitni stari rezultat iste analize
    nove_vrstice = []

    for stara in vrstice:
        stari_kljuc = (
            stara["n"],
            stara["delta"],
            float(stara["alpha"])
        )

        if stari_kljuc != nov_kljuc:
            nove_vrstice.append(stara)

    # Dodamo novi rezultat
    nove_vrstice.append(dict(zip(STOLPCI, vrstica)))

    # Zapisemo celotno aktualno tabelo
    with open(datoteka, "w", newline="", encoding="utf-8") as f:
        pisec = csv.DictWriter(f, fieldnames=STOLPCI)
        pisec.writeheader()
        pisec.writerows(nove_vrstice)
