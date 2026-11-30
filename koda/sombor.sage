
# ============================================================
# GENERALIZIRANI SOMBORJEV INDEKS
# ============================================================

def sombor_indeks(G, alpha):
    """
    Izracuna generalizirani Somborjev indeks grafa G.

    Parametri:
        G     - graf
        alpha - parameter iz intervala (0, 1)

    Vrne:
        Vrednost generaliziranega Somborjevega indeksa.
    """

    # Preverimo, ali je alpha v dovoljenem intervalu
    if not 0 < alpha < 1:
        raise ValueError("Parameter alpha mora biti iz intervala (0, 1).")

    # Zacetna vrednost indeksa
    indeks = 0

    # Pregledamo vse povezave grafa
    for u, v in G.edges(labels=False):

        # Stopnji krajišč povezave
        du = G.degree(u)
        dv = G.degree(v)

        # Prispevek povezave k Somborjevemu indeksu
        indeks += (du**2 + dv**2)**alpha

    return indeks
