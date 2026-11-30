
# ============================================================
# GLAVNI PROGRAM
# ============================================================

# Nalozimo vse potrebne datoteke
load("koda/sombor.sage")
load("koda/generiranje.sage")
load("koda/klasifikacija.sage")
load("koda/iskanje_maksimuma.sage")
load("koda/analiza.sage")
load("koda/risanje.sage")
load("koda/shranjevanje.sage")


def glavni_program(n, delta, alfa_vrednosti):
    """
    Izvede analizo najvecjega generaliziranega
    Somborjevega indeksa za podane parametre.
    """

    # Izvedemo analizo za vse vrednosti alfa
    rezultati = analiza_alfa(n, delta, alfa_vrednosti)

    return rezultati



# ============================================================
# ANALIZA IN RISANJE ZA VEC VREDNOSTI ALFA
# ============================================================

def analiza_in_risanje(n, delta, alfa_vrednosti):
    import time

    # Zacetni seznam rezultatov
    rezultati = []

    # Obravnavamo vsako vrednost alfa posebej
    for alpha in alfa_vrednosti:

        print("--------------------------------")
        print(f"Analiza za alpha = {alpha}")
        print("--------------------------------")

        # Zaznamo zacetni cas racunanja
        cas_zacetek = time.perf_counter()

        # Poišcemo najvecji indeks in ekstremalna drevesa
        najvecji_indeks, najboljsa_drevesa = poisci_maksimum(
            n, delta, alpha
        )

        # Izmerimo cas iskanja maksimuma
        cas_konec = time.perf_counter()
        cas_sekund = cas_konec - cas_zacetek

        # Narise in shrani vsa ekstremalna drevesa
        narisi_drevesa(
            n, delta, alpha, najboljsa_drevesa
        )

        # Pripravimo vrstico za CSV
        vrstica = pripravi_vrstico(
            n,
            delta,
            alpha,
            najvecji_indeks,
            najboljsa_drevesa,
            cas_sekund
        )

        # Shranimo rezultat v zgodovino
        shrani_v_zgodovino(vrstica)

        # Posodobimo aktualne rezultate
        shrani_aktualni_rezultat(vrstica)

        # Dodamo rezultat v seznam
        rezultati.append((
            alpha,
            najvecji_indeks,
            len(najboljsa_drevesa)
        ))

        print(f"Najvecji indeks: {najvecji_indeks}")
        print(f"Stevilo ekstremalnih dreves: {len(najboljsa_drevesa)}")
        print(f"Cas racunanja: {cas_sekund:.2f} sekund")

    return rezultati
