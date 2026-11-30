
# ============================================================
# ISKANJE NAJVEČJEGA SOMBORJEVEGA INDEKSA
# ============================================================

def poisci_maksimum(n, delta, alpha):
    """
    Poisci drevesa z najvecjim generaliziranim
    Somborjevim indeksom.

    Parametri:
        n     - stevilo vozlisc drevesa
        delta - zahtevana najvecja stopnja
        alpha - parameter generaliziranega Somborjevega indeksa

    Vrne:
        Najvecjo vrednost indeksa in vsa drevesa,
        ki dosezejo to vrednost.
    """

    # Zacetna najvecja vrednost indeksa
    najvecji_indeks = None

    # Seznam dreves z najvecjim indeksom
    najboljsa_drevesa = []

    # Pregledamo vsa ustrezna drevesa
    for G in generiraj_drevesa(n, delta):

        # Izracunamo Somborjev indeks drevesa
        indeks = sombor_indeks(G, alpha)

        # Preverimo, ali smo nasli boljsi rezultat
        if najvecji_indeks is None or indeks > najvecji_indeks:

            # Posodobimo najvecji indeks
            najvecji_indeks = indeks

            # Shranimo novo najboljse drevo
            najboljsa_drevesa = [G]

        # Preverimo, ali je indeks enak najvecjemu
        elif indeks == najvecji_indeks:

            # Dodamo drevo med najboljsa drevesa
            najboljsa_drevesa.append(G)

    return najvecji_indeks, najboljsa_drevesa
