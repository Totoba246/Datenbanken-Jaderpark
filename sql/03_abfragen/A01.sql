-- A1 (BEISPIEL): Gesamte Gehegefläche pro Themenbereich
SELECT t.name AS themenbereich,
       COUNT(g.gehege_id) AS anzahl_gehege,
       SUM(g.flaeche_m2) AS flaeche_gesamt_m2
FROM themenbereich t
LEFT JOIN gehege g ON g.themenbereich_id = t.themenbereich_id
GROUP BY t.name
ORDER BY flaeche_gesamt_m2 DESC NULLS LAST;
