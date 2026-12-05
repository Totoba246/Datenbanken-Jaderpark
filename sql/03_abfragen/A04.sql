CREATE OR REPLACE VIEW personalkosten_august_2026 AS
SELECT m.mitarbeiter_id,
       m.mitarbeiter_vorname,
       m.mitarbeiter_nachname,
       m.stundenzahl_woche,
       ROUND(COALESCE(SUM(s.mehrarbeit_min), 0) / 60.0, 2) AS mehrarbeit_std,
       ROUND(m.stundenzahl_woche * 4.33 * m.stundenlohn
             + COALESCE(SUM(s.mehrarbeit_min / 60.0 * m.stundenlohn
                            * (1 + m.ueberstunden_zuschlag / 100)), 0), 2)
         AS personalkosten
FROM mitarbeiter m
LEFT JOIN schicht s ON s.mitarbeiter_id = m.mitarbeiter_id
                   AND s.schicht_datum BETWEEN DATE '2026-08-01' AND DATE '2026-08-31'
WHERE m.eintrittsdatum <= DATE '2026-08-31'
GROUP BY m.mitarbeiter_id, m.mitarbeiter_vorname, m.mitarbeiter_nachname,
         m.stundenzahl_woche, m.stundenlohn;

SELECT *
FROM personalkosten_august_2026
ORDER BY mitarbeiter_id;

SELECT SUM(personalkosten) AS gesamtkosten
FROM personalkosten_august_2026;