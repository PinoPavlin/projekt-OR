
# ============================================================
# KLASIFIKACIJA DREVES
# ============================================================

def stopnje_na_povezavah(G):
    """
    Doloci pare stopenj krajišč vseh povezav grafa G.

    Parametri:
        G - graf

    Vrne:
        Urejen seznam parov stopenj na povezavah.
    """

    # Zacetni seznam parov stopenj
    pari = []

    stopnje = {v: G.degree(v) for v in G}

    # Pregledamo vse povezave grafa
    for u, v in G.edges(labels=False):

        # Dolocimo stopnji krajišč povezave
        du = stopnje[u]
        dv = stopnje[v]

        # Par stopenj zapisemo v narascajocem vrstnem redu
        par = tuple(sorted((du, dv)))

        # Par dodamo v seznam
        pari.append(par)

    # Uredimo pare stopenj
    pari.sort()

    return tuple(pari)
