load('koda/sombor.sage')
load('koda/hevristika.sage')


delta = 5
ponovitve = 100
koraki = 7000


alfe = [0.001, 0.01, 0.05, 
        0.1, 0.25, 0.45, 0.6, 
        0.75, 0.9, 0.99]


for n in [100]:
        analiza_hevristike(n, delta, alfe, ponovitve, koraki)



