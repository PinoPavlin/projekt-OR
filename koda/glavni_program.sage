# ============================================================
# GLAVNI PROGRAM
# ============================================================
from datetime import datetime

load("koda/sombor.sage")
load("koda/generiranje.sage")
load("koda/klasifikacija.sage")
load("koda/iskanje_maksimuma.sage")
load("koda/analiza.sage")
load("koda/risanje.sage")
load("koda/shranjevanje.sage")


def glavni_program(n, delta, alfa_vrednosti):
    return analiza_alfa(n, delta, alfa_vrednosti)


def analiza_in_risanje(n, delta, alfa_vrednosti):

    print(datetime.now().strftime("%H:%M:%S"))
    print(f"\n---------------\nn = {n}\n---------------\n")

    alfe = list(alfa_vrednosti)
    # Vse maksimume poiscemo v istem prehodu skozi drevesa.
    maksimumi, drevesa, stevilo, razredi, cas = poisci_maksimume(n, delta, alfe)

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
        print(f"Hipoteza: {all(preveri_hipotezo(G, delta) for G in najboljsa_drevesa)}")

        

    # Tabelo shranimo pred risanjem, da rezultatov ne izgubimo.
    shrani_aktualne_rezultate(vrstice)
    for i, alpha in enumerate(alfe):
        narisi_drevesa(n, delta, alpha, drevesa[i])

    print(f"n = {n} | Skupni čas iskanja za vse alfe: {cas:.2f} sekund")

    return rezultati

    
