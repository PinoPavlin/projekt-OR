
# ============================================================
# GENERIRANJE DREVES
# ============================================================

def generiraj_drevesa(n, delta):
    """
    Generira vsa neizomorfna drevesa z n vozlisci
    in najvecjo stopnjo natanko delta.

    Parametri:
        n     - stevilo vozlisc drevesa
        delta - zahtevana najvecja stopnja

    Vrne:
        Generirana drevesa, ki ustrezajo pogojem.
    """

    # Preverimo, ali je zahtevana kombinacija mogoca
    if n < delta + 1:
        raise ValueError("Premalo vozlisc za zahtevano najvecjo stopnjo.")

    # Nastavimo pogoje za generiranje dreves
    options = f"-c -D{delta} {n} {n-1}:{n-1}"

    # Generiramo vsa neizomorfna drevesa
    for G in graphs.nauty_geng(options):

        # Obdrzimo samo drevesa z najvecjo stopnjo natanko delta
        if max(G.degree()) == delta:
            yield G
