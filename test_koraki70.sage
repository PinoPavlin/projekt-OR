load('koda/sombor.sage')

#  n, delta = 70, 7
#  log = {0.001: 69.276, 0.01: 71.811, 0.05: 84.267, 0.1: 102.892, 0.2: 153.602,
#         0.3: 229.136, 0.4: 342.209, 0.5: 510.540, 0.6: 761.592, 0.7: 1143.579}
#  napacna = {0.01, 0.1, 0.3, 0.4, 0.6}      # tam je log pokazal hipoteza = False
#  
#  # vsa drevesa, ki izpolnjujejo hipotezo (najvec eno vozlisce stopnje != 1, delta)
#  kandidati = []
#  for m in range(2, n):
#      d = n + m - 2 - (m - 1) * delta       # stopnja posebnega notranjega vozlisca
#      if not (2 <= d <= delta):
#          continue
#      for T in graphs.trees(m):
#          for s in range(m):
#              stopnje = [delta] * m
#              stopnje[s] = d
#              if any(T.degree(v) > stopnje[v] for v in range(m)):
#                  continue
#              G = T.copy()
#              novi = m
#              for v in range(m):
#                  for _ in range(stopnje[v] - T.degree(v)):
#                      G.add_edge(v, novi)
#                      novi += 1
#              assert G.order() == n and G.is_tree() and max(G.degree()) == delta
#              kandidati.append(G)
#  print("Kandidatov z izpolnjeno hipotezo:", len(kandidati), flush=True)
#  
#  for a in sorted(log):
#      naj = max(float(sombor_indeks(G, a)) for G in kandidati)
#      r = log[a] - naj
#      if r > 0.001:
#          ocena = "LOG VISJI -> PRAVI PROTIPRIMER"
#      elif r < -0.001:
#          ocena = "log nizji -> hevristika ni nasla optimuma"
#      else:
#          ocena = "enako"
#      print(f"alpha={a:<6} hipoteza_najboljsa={naj:.3f} log={log[a]:.3f} "
#            f"{'(False v logu)' if a in napacna else '(True v logu)'}  {ocena}", flush=True)


n, delta = 100, 7

# Rezultati iz hevristicnih izpisov za n = 100.
log = {
    0.01: 103.043,
    0.05: 120.943,
    0.1: 147.770,
    0.4: 493.047
}

# Alfe, pri katerih je hevristika pokazala hipoteza = False.
napacna = {0.01, 0.05, 0.1, 0.4}

# Najboljsi indeks med drevesi, ki izpolnjujejo hipotezo.
najboljsi = {a: float('-inf') for a in log}
stevilo_kandidatov = 0

# Vsa drevesa, ki izpolnjujejo hipotezo:
# najvec eno vozlisce stopnje razlicne od 1 in delta.
for m in range(2, n):
    d = n + m - 2 - (m - 1) * delta

    if not (2 <= d <= delta):
        continue

    for T in graphs.trees(m):
        for s in range(m):
            stopnje = [delta] * m
            stopnje[s] = d

            if any(T.degree(v) > stopnje[v] for v in range(m)):
                continue

            G = T.copy()
            novi = m

            for v in range(m):
                for _ in range(stopnje[v] - T.degree(v)):
                    G.add_edge(v, novi)
                    novi += 1

            assert G.order() == n and G.is_tree() and max(G.degree()) == delta

            stevilo_kandidatov += 1

            # Osnove za izracun Somborjevega indeksa na vseh povezavah.
            osnove = [
                G.degree(u)**2 + G.degree(v)**2
                for u, v in G.edges(labels=False)
            ]

            for a in log:
                indeks = sum(float(x)**a for x in osnove)

                if indeks > najboljsi[a]:
                    najboljsi[a] = indeks

print("Kandidatov z izpolnjeno hipotezo:", stevilo_kandidatov, flush=True)

for a in sorted(log):
    naj = najboljsi[a]
    r = log[a] - naj

    if r > 0.001:
        ocena = "LOG VISJI -> PRAVI PROTIPRIMER"
    elif r < -0.001:
        ocena = "log nizji -> hevristika ni nasla optimuma"
    else:
        ocena = "enako"

    print(
        f"alpha={a:<6} hipoteza_najboljsa={naj:.3f} "
        f"log={log[a]:.3f} "
        f"{'(False v logu)' if a in napacna else '(True v logu)'}  "
        f"{ocena}",
        flush=True
    )
