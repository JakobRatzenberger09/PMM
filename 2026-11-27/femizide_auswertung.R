# ============================================================
#  Femizide in Österreich – Auswertung für RStudio
#  Datenstand: 27.11.2026
# ============================================================
# In RStudio: Session > Set Working Directory > To Source File Location
# Danach das gesamte Skript ausführen.

# --- 1. Daten einlesen --------------------------------------

jahre <- read.csv(
  "femizide_oesterreich_jahre.csv",
  fileEncoding = "UTF-8",
  stringsAsFactors = FALSE
)

faelle <- read.csv(
  "femizide_2026_faelle.csv",
  fileEncoding = "UTF-8",
  stringsAsFactors = FALSE,
  na.strings = c("", "NA")
)

kennzahlen <- read.csv(
  "fpoe_femizid_studien_kennzahlen.csv",
  fileEncoding = "UTF-8",
  stringsAsFactors = FALSE,
  na.strings = c("", "NA")
)

# Datum und Zahlen sauber typisieren
faelle$datum <- as.Date(faelle$datum)
faelle$alter_opfer <- as.integer(faelle$alter_opfer)
faelle$alter_taeter <- as.integer(faelle$alter_taeter)
jahre$jahr <- as.integer(jahre$jahr)
jahre$anzahl_femizide <- as.integer(jahre$anzahl_femizide)

# --- 2. Überblick -------------------------------------------

str(jahre)
str(faelle)
str(kennzahlen)

print(jahre)
summary(faelle$alter_opfer)
table(faelle$bundesland)
table(faelle$beziehung)

# --- 3. Beispielplots (Basis-R, keine Pakete nötig) ---------

# 3a) Mutmaßliche Femizide pro Jahr
png("femizide_pro_jahr.png", width = 1400, height = 900, res = 150)
bp <- barplot(
  jahre$anzahl_femizide,
  names.arg = jahre$jahr,
  col = "#2f6fa8",
  border = NA,
  main = "Mutmaßliche Femizide in Österreich",
  xlab = "Jahr",
  ylab = "Anzahl",
  ylim = c(0, max(jahre$anzahl_femizide) * 1.2)
)
text(
  x = bp,
  y = jahre$anzahl_femizide,
  labels = jahre$anzahl_femizide,
  pos = 3,
  cex = 1.1
)
dev.off()

# 3b) Beziehung zwischen Opfer und Täter (Fälle 2026)
rel <- sort(table(faelle$beziehung), decreasing = TRUE)
png("femizide_2026_beziehung.png", width = 1600, height = 1000, res = 150)
par(mar = c(4, 12, 3, 1))
barplot(
  rel,
  horiz = TRUE,
  las = 1,
  col = "#8c4a5e",
  border = NA,
  main = "Femizide 2026: Beziehung Opfer–Täter",
  xlab = "Anzahl"
)
dev.off()

# 3c) Herkunft der Täter in der IKF-Studie 2023
h2023 <- subset(
  kennzahlen,
  publikationsjahr == 2023 & bereich == "Herkunft"
)
h2023 <- h2023[order(h2023$wert, decreasing = TRUE), ]

png("femizid_taeter_herkunft_2023.png", width = 1600, height = 1000, res = 150)
par(mar = c(4, 16, 3, 1))
barplot(
  h2023$wert,
  names.arg = h2023$kennzahl,
  horiz = TRUE,
  las = 1,
  col = "#3c6e47",
  border = NA,
  main = "Herkunft der Femizid-Täter (IKF 2023)",
  xlab = "Prozent"
)
dev.off()

# 3d) Kennzahlen der FPÖ-initiierten Studie 2019
s2019 <- subset(
  kennzahlen,
  publikationsjahr == 2020 & bereich %in% c("Opfer", "Täter", "Tat")
)
print(s2019[, c("kennzahl", "wert", "einheit")])

# --- 4. Hinweise --------------------------------------------

cat("\nFertig. Die PNG-Dateien liegen im Arbeitsverzeichnis:\n")
cat(getwd(), "\n")
cat("\nWichtig: AÖF-Zahlen sind mutmaßliche Femizide auf Basis von Medienberichten,\n")
cat("keine amtliche Statistik. Die Studien 2019 und 2023 sind nicht direkt vergleichbar.\n")
