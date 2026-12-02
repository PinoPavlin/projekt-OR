# ============================================================
# ANALIZA REZULTATOV ZA RAZLICNE VREDNOSTI ALFA
# ============================================================


def analiza_alfa(n, delta, alfa_vrednosti):
    """Vrne alfo, najvecji indeks in stevilo ekstremalnih dreves."""
    alfe = list(alfa_vrednosti)
    maksimumi, drevesa, _, _, _ = poisci_maksimume(n, delta, alfe)

    rezultati = []
    for i, alpha in enumerate(alfe):
        rezultati.append((alpha, maksimumi[i], len(drevesa[i])))
    return rezultati


def preveri_hipotezo(G, delta):
    """Ali ima drevo najvec eno vozlisce stopnje med 1 in delta?"""
    stevilo = 0
    for d in G.degree():
        if d != 1 and d != delta:
            stevilo += 1
    return stevilo <= 1


def stopnje_iz_razreda(razred):
    """Iz parov stopenj dobimo stopnje vseh vozlisc brez generiranja."""
    kraji = {}
    for i, j in razred:
        kraji[i] = kraji.get(i, 0) + 1
        kraji[j] = kraji.get(j, 0) + 1

    stopnje = []
    for d in kraji:
        # Vozlisce stopnje d je krajisce natanko d povezav.
        stopnje += [d] * (kraji[d] // d)
    return sorted(stopnje, reverse=True)
