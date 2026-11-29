# Programmentwurf Datenbanken – Jaderpark

DHBW, Kurs TINF25D-KI, Modul Datenbanken (T4INF2004).
**Abgabe: 06.12.2026, 23:59 in Moodle.**

## Struktur

```
shared/              gemeinsam für beide Teile
  meta.tex           ← Namen, Zuordnung, UoD, RDBMS: HIER zuerst ausfüllen
  preamble.tex       Pakete, SQL-Listing-Stil, eigene Befehle (\pk, \fk, \todo …)
  titelseite.tex
  zusicherung.tex    \zusicherung{Text}{Ort} – Text + Datum + Unterschriftslinie
  hilfsmittel.tex    Pflichtangabe KI-Tools mit Einsatzzweck
  literatur.bib      Quellen
teil1/main.tex       PDF 1 (Kapitel 1.1–1.7), Kapitel in teil1/kapitel/
teil2/main.tex       PDF 2 (Kapitel 2.1–2.7), Kapitel in teil2/kapitel/
sql/
  01_ddl.sql         Kapitel 2.4 (wird direkt ins PDF eingebunden)
  02_inserts.sql     Kapitel 2.5
  03_abfragen/A01.sql … A10.sql   Kapitel 2.6
  test.sh            führt alles gegen PostgreSQL aus
abbildungen/         erm.pdf (Teil 1), erm-korrigiert.pdf (Teil 2)
```

SQL wird **nur** in `sql/` bearbeitet. Die PDFs binden diese Dateien direkt ein,
sodass im PDF genau das steht, was getestet wurde.

## Bauen

**VS Code:** Erweiterung *LaTeX Workshop* installieren (wird beim Öffnen
vorgeschlagen). `teil1/main.tex` oder `teil2/main.tex` öffnen und speichern,
dann wird automatisch mit LuaLaTeX gebaut. Das PDF liegt in `teil1/build/main.pdf`.

**Terminal:**
```
make           # beide PDFs
make abgabe    # PDFs mit korrektem Moodle-Dateinamen nach abgabe/
make sqltest   # SQL gegen lokale PostgreSQL-DB testen
```

Benötigt: eine TeX-Distribution (MiKTeX oder TeX Live) mit LuaLaTeX, latexmk und biber.
Unter Windows bringt MiKTeX fehlende Pakete beim ersten Bauen automatisch mit.

**Warum LuaLaTeX?** Mit pdfLaTeX gehen Umlaute in SQL-Listings kaputt, und beim
Kopieren aus dem PDF entstehen falsche Zeichen. Die Vorlage ist so eingestellt,
dass Copy & Paste aus dem PDF gültiges SQL ergibt (getestet).

## Konventionen

- `\todo{…}` markiert offene Stellen rot. **Vor der Abgabe:** im PDF nach „TODO“ suchen.
- Relationenmodell: `\relation{Tier}{\pk{tier\_id}, name, \fk{gehege\_id}}`
- Kardinalitäten: `\minmax{0}{n}`
- Geschäftsregeln in 1.3 als GR1, GR2 … nummerieren und in 2.4 darauf verweisen.

## Abgabe-Checkliste

- [ ] `shared/meta.tex` vollständig (Zuordnung, Namen, UoD)
- [ ] Ort in den Zusicherungen (1.7, 2.1, 2.7) eingetragen, ausgedruckt/unterschrieben bzw. Unterschrift eingefügt
- [ ] Keine TODOs mehr im PDF
- [ ] KI-Nutzung in „Verwendete Hilfsmittel“ vollständig
- [ ] SQL **aus dem fertigen PDF** kopiert und erfolgreich ausgeführt
- [ ] 5 Tupel pro Tabelle (`make sqltest` zeigt die Anzahl)
- [ ] Dateinamen: `TINF25D_<Zuordnung>_<Nachname>_<Vorname>_Kapitel….pdf`
