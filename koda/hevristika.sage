import random
import time
import csv
import os

# 1. Nakljucno drevo z najvecjo stopnjo delta

def nakljucno_drevo(n, delta):
    if not 2 <= delta < n:
        raise ValueError('Veljati mora 2 <= delta < n.')
    G = graphs.StarGraph(delta)
    for v in range(delta + 1, n):
        moznosti = [u for u in G if G.degree(u) < delta]
        u = random.choice(moznosti)
        G.add_edge(u, v)
    return G


# 2. Premik nakljucnega lista

def premakni_list(G, delta):
    H = G.copy()
    listi = [v for v in H if H.degree(v) == 1]
    v = random.choice(listi)
    u = H.neighbors(v)[0]
    moznosti = [w for w in H if w != v and w != u
                and H.degree(w) < delta]
    if not moznosti:
        return None
    w = random.choice(moznosti)
    H.delete_edge(u, v)
    H.add_edge(w, v)
    if max(H.degree()) == delta:
        return H
    return None


# 3. Premik cele veje

def premakni_vejo(G, delta):
    H = G.copy()
    u, v = random.choice(H.edges(labels=False))
    # Nakljucno izberemo, katero stran povezave premikamo.
    if random.choice([True, False]):
        u, v = v, u
    # Veja na strani v mora imeti vsaj dve vozlisci.
    if H.degree(v) == 1:
        return None
    H.delete_edge(u, v)
    # Nova pritrditev mora biti na drugi strani odstranjene povezave.
    moznosti = [w for w in H.connected_component_containing_vertex(u)
                if w != u and H.degree(w) < delta]
    if not moznosti:
        return None
    w = random.choice(moznosti)
    H.add_edge(w, v)
    if max(H.degree()) == delta:
        return H
    return None


# 4. Iskanje iz enega zacetnega drevesa

def hevristika(n, delta, alpha, koraki):
    G = nakljucno_drevo(n, delta)
    indeks = float(sombor_indeks(G, alpha))
    pregledanih = 1
    for i in range(koraki):
        if random.choice([True, False]):
            H = premakni_list(G, delta)
        else:
            H = premakni_vejo(G, delta)
        if H is None:
            continue
        novi = float(sombor_indeks(H, alpha))
        pregledanih += 1
        if novi > indeks + 1e-10:
            G = H
            indeks = novi
    return G, indeks, pregledanih


# 5. Iskanje iz vec zacetnih dreves

def poisci_hevristicni_maksimum(n, delta, alpha, ponovitve, koraki):
    if ponovitve < 1:
        raise ValueError('Potrebujemo vsaj eno ponovitev.')
    najboljsi = -float('inf')
    drevesa = []
    skupaj = 0
    for i in range(ponovitve):
        G, indeks, pregledanih = hevristika(n, delta, alpha, koraki)
        skupaj += pregledanih
        if indeks > najboljsi + 1e-10:
            najboljsi = indeks
            drevesa = [G]
        elif abs(indeks - najboljsi) <= 1e-10:
            if not any(G.is_isomorphic(H) for H in drevesa):
                drevesa.append(G)
    return najboljsi, drevesa, skupaj


# 6. Preverjanje hipoteze

def preveri_hipotezo(G, delta):
    posebna = [v for v in G if G.degree(v) not in [1, delta]]
    return len(posebna) <= 1


# 7. Analiza in shranjevanje rezultatov

def analiza_hevristike(n, delta, alfa_vrednosti, ponovitve, koraki):
    print()
    print(f"Zacetek: {time.strftime('%H:%M:%S')}")
    print(f"---------------- n = {n} ----------------")
    print(f"Delta = {delta}, ponovitve = {ponovitve}, koraki = {koraki}")
    print()

    mapa = f'rezultati/hevristika/delta_{delta}/n_{n}'
    os.makedirs(mapa, exist_ok=True)
    with open(os.path.join(mapa, 'rezultati.csv'), 'w', newline='', encoding='utf-8') as f:
        pisec = csv.writer(f)
        pisec.writerow(['n', 'delta', 'alpha', 'najboljsi_indeks',
                        'stevilo_najboljsih', 'pregledanih', 'cas_sekund',
                        'stopnje', 'hipoteza_velja_za_vsa'])
        for alpha in alfa_vrednosti:
            zacetek = time.perf_counter()
            indeks, drevesa, skupaj = poisci_hevristicni_maksimum(
                n, delta, alpha, ponovitve, koraki)
            cas = time.perf_counter() - zacetek
            stopnje = [sorted(G.degree(), reverse=True) for G in drevesa]
            hipoteza = all(preveri_hipotezo(G, delta) for G in drevesa)
            pisec.writerow([n, delta, str(alpha), indeks, len(drevesa),
                            skupaj, cas, stopnje, hipoteza])
            print(f"alpha = {float(alpha):.3f} | indeks = {indeks:.3f} | "
                  f"drevesa = {len(drevesa)} | pregledanih = {skupaj} | "
                  f"cas = {cas:.3f} s | hipoteza = {hipoteza}", flush=True)
            for i, G in enumerate(drevesa, start=1):
                oznake = {v: str(G.degree(v)) for v in G}
                G.plot(vertex_labels=oznake, figsize=22).save(
                    os.path.join(mapa, f'drevo_alpha_{alpha}_{i}.png'))
