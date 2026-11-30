DATENSÄTZE ZUR FEMIZID-RECHERCHE
Stand: 27.11.2026
Ordner: C:\Users\jakob\Documents\HTL\PMM Graf\PMM\2026-11-27

------------------------------------------------------------
1. femizide_oesterreich_jahre.csv
------------------------------------------------------------
Jahreszahlen der mutmaßlichen Femizide in Österreich.

Spalten:
- jahr: Kalenderjahr (numerisch)
- anzahl_femizide: Anzahl der mutmaßlichen Femizide (numerisch)
- quelle: Quelle der Zählung
- anmerkung: Hinweis zur Zählung

Zeilen: 4 (2023–2026)

------------------------------------------------------------
2. femizide_2026_faelle.csv
------------------------------------------------------------
Fallliste der 20 mutmaßlichen Femizide in Österreich im Jahr 2026
(Stand 18.11.2026), transkribiert aus der AÖF-Liste.

Spalten:
- nr: laufende Nummer
- datum: Tat-/Bekanntwerdedatum (YYYY-MM-DD)
- ort: Ort bzw. Bezirk
- bundesland: Bundesland
- beziehung: Beziehung Opfer–Täter
- alter_opfer: Alter des Opfers in Jahren (bei „ca.“/„über“ gerundet)
- alter_taeter: Alter des Täters in Jahren (bei „ca.“/„über“ gerundet)
- alter_anmerkung: Hinweis, wenn das Alter nur ungefähr bekannt ist
- betroffene_kinder: direkt betroffene Kinder bzw. Angehörige
- quelle: AÖF-Liste 2026
- medium: ursprüngliche Medienquelle(n)

Zeilen: 20
Hinweis: Bei zwei Fällen (Nr. 10 und 11) handelt es sich um zwei Opfer
derselben Tat; die AÖF zählt beide als eigene Femizide.

------------------------------------------------------------
3. fpoe_femizid_studien_kennzahlen.csv
------------------------------------------------------------
Kennzahlen aus zwei Studien im Long-Format (eine Beobachtung pro Zeile).

Spalten:
- studie: Name der Studie
- publikationsjahr: Jahr der Veröffentlichung (numerisch)
- zeitraum: Untersuchungszeitraum
- bereich: thematische Gruppe (Gesamt, Opfer, Täter, Tat, Beziehung, Herkunft)
- kennzahl: Bezeichnung der Kennzahl
- wert: Zahlenwert (numerisch)
- einheit: Anzahl oder Prozent
- quelle: Kurzangabe der Studie
- anmerkung: ergänzende Hinweise

Zeilen: 43
Wichtig: „wert“ enthält sowohl Anzahlen als auch Prozentwerte.
Zum Filtern immer „einheit“ beachten.

------------------------------------------------------------
4. femizide_auswertung.R
------------------------------------------------------------
Beispielskript für RStudio:
- liest alle drei CSVs ein
- typisiert Datum und Zahlen
- gibt Übersichten aus
- erstellt drei PNG-Diagramme

In RStudio: Session > Set Working Directory > To Source File Location
Danach das Skript komplett ausführen.

------------------------------------------------------------
Technische Hinweise
------------------------------------------------------------
- Trennzeichen: Komma (,)
- Dezimaltrennzeichen: Punkt (.)
- Kodierung: UTF-8
- Erste Zeile: Spaltennamen
- Fehlende Werte: leere Zellen bzw. NA

Einlesen in RStudio:

library(readr)
jahre <- read_csv("femizide_oesterreich_jahre.csv")
faelle <- read_csv("femizide_2026_faelle.csv")
kennzahlen <- read_csv("fpoe_femizid_studien_kennzahlen.csv")

Alternativ mit Basis-R:

jahre <- read.csv("femizide_oesterreich_jahre.csv", fileEncoding = "UTF-8")

------------------------------------------------------------
Inhaltliche Hinweise
------------------------------------------------------------
- Es gibt in Österreich keinen eigenen Straftatbestand „Femizid“.
- Die AÖF-Zahlen sind mutmaßliche Femizide auf Basis von Medienberichten,
  keine amtliche Statistik.
- Die Studie von 2019/2020 und die IKF-Studie von 2023 verwenden
  unterschiedliche Zeiträume, Datenquellen und Definitionen.
  Ihre Zahlen sind daher nicht direkt vergleichbar.
- Die 2019/2020-Studie geht politisch auf die Initiative von
  FPÖ-Innenminister Herbert Kickl zurück; die große IKF-Studie 2023
  wurde vom Bundeskanzleramt, BMI und BMJ beauftragt.
