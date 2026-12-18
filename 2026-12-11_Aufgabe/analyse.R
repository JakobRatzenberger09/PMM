# Praxistest PMM, 2026-12-11 – Aufgabe 1: Teiglinge in der Bäckerei
# RStudio-Projekt: 2026-12-11_Aufgabe.Rproj (Wurzel = dieser Ordner mit daten/)

library(tidyverse)

# 1. Einlesen: Semikolon als Trennzeichen, Dezimalkomma -> read_csv2()
daten <- read_csv2("daten/teiglinge.csv")

# Kontrolle gegen die Datei: die ersten Gewichte müssen 79,3, 79,3, 79,9, ... sein.
# (read_delim() ohne Dezimalkomma würde z. B. 79,3 stillschweigend als 793 lesen.)
print(daten, n = 10)
stopifnot(is.numeric(daten$gewicht_g),
          abs(daten$gewicht_g[1] - 79.3) < 1e-9)

# 2. Spalte is_ok: Sollgewicht 80 g, Toleranz ± 1,5 g (78,5 bis 81,5 g).
#    Teiglinge ohne Gewicht bekommen NA.
daten <- daten |>
  mutate(is_ok = if_else(is.na(gewicht_g), NA,
                         if_else(abs(gewicht_g - 80) > 1.5,
                                 "ausserhalb", "in_Toleranz")))

# Kontrolle: acht Teiglinge ohne Gewicht (NA) in is_ok
table(daten$is_ok, useNA = "ifany")

# 3. Kreuztabelle Backlinie × is_ok und Chi-Quadrat-Test
tab <- table(daten$linie, daten$is_ok)
tab
chisq.test(tab)
