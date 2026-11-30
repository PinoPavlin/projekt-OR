
# ============================================================
# RISANJE EKSTREMALNIH DREVES
# ============================================================

def narisi_drevesa(n, delta, alpha, drevesa):
    """
    Narise in shrani vsa drevesa z najvecjim indeksom.

    Parametri:
        n       - stevilo vozlisc
        delta   - najvecja stopnja
        alpha   - parameter alfa
        drevesa - seznam ekstremalnih dreves
    """

    # Uvozimo orodje za delo z datotekami
    import os

    # Ustvarimo mapo za shranjevanje slik
    mapa = "rezultati/grafi"
    os.makedirs(mapa, exist_ok=True)

    # Narise in shrani vsako ekstremalno drevo
    for i, G in enumerate(drevesa, start=1):

        # Oznake vozlisc so njihove stopnje
        oznake = {
            v: str(G.degree(v))
            for v in G
        }

        # Narise drevo
        slika = G.plot(
            vertex_labels=oznake,
            figsize=6
        )

        # Dolocimo ime datoteke
        ime = f"drevo_n{n}_delta{delta}_alpha{alpha}_{i}.png"

        # Shranimo sliko
        slika.save(os.path.join(mapa, ime))

    print(f"Shranjeno {len(drevesa)} dreves za alpha = {alpha}.")
