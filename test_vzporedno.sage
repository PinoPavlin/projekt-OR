# ============================================================
# TEST: vzporedna in navadna razlicica morata dati ISTE rezultate.
# Zagon iz korena:  sage test_vzporedno.sage
# ============================================================
load("koda/sombor.sage")
load("koda/generiranje.sage")
load("koda/klasifikacija.sage")
load("koda/iskanje_maksimuma.sage")
load("koda/vzporedno.sage")

DELTA = 6
N = 16
alfe = [0.01, 0.1, 0.3, 0.5, 0.7, 0.9, 0.99]

m1, d1, s1, r1, c1 = poisci_maksimume(N, DELTA, alfe)
m2, d2, s2, r2, c2 = poisci_maksimume_vzporedno(N, DELTA, alfe, procesi=10)

print(f"navadno:    {c1:.1f} s | dreves {s1} | razredov {r1}")
print(f"vzporedno:  {c2:.1f} s | dreves {s2} | razredov {r2}")

assert s1 == s2, "razlicno stevilo dreves"
assert r1 == r2, "razlicno stevilo razredov"
for i, a in enumerate(alfe):
    assert abs(m1[i] - m2[i]) < 1e-9, f"razlicen maksimum pri alfa={a}"
    assert len(d1[i]) == len(d2[i]), f"razlicno stevilo ekstremalnih pri alfa={a}"
    # isti izomorfni razredi dreves
    k1 = sorted(G.canonical_label().graph6_string() for G in d1[i])
    k2 = sorted(G.canonical_label().graph6_string() for G in d2[i])
    assert k1 == k2, f"razlicna ekstremalna drevesa pri alfa={a}"
print("TEST USPESEN: obe razlicici dasta enake rezultate.")
