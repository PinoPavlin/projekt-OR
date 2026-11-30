
# ============================================================
# ANALIZA REZULTATOV ZA RAZLICNE VREDNOSTI ALFA
# ============================================================

def analiza_alfa(n, delta, alfa_vrednosti):
    """
    Analizira najvecji Somborjev indeks za razlicne
    vrednosti parametra alfa.

    Parametri:
        n             - stevilo vozlisc drevesa
        delta         - zahtevana najvecja stopnja
        alfa_vrednosti - seznam vrednosti parametra alfa

    Vrne:
        Seznam rezultatov za posamezne vrednosti alfa.
    """

    # Zacetni seznam rezultatov
    rezultati = []

    # Pregledamo vse podane vrednosti alfa
    for alpha in alfa_vrednosti:

        # Poišcemo najvecji indeks in najboljsa drevesa
        najvecji, najboljsa = poisci_maksimum(n, delta, alpha)

        # Shranimo rezultate analize
        rezultati.append((alpha, najvecji, len(najboljsa)))

    return rezultati
