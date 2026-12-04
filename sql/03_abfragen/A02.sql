SELECT a.anlage_bezeichnung,
       s.schicht_datum,
       COUNT(DISTINCT s.mitarbeiter_id) AS eingeteilt,
       f.noetige_mitarbeiter,
       CASE WHEN COUNT(DISTINCT s.mitarbeiter_id) >= f.noetige_mitarbeiter
            THEN 'ok'
            ELSE 'unterbesetzt'
       END AS besetzung
FROM fahrgeschaeft f
JOIN anlage a ON a.anlage_id = f.anlage_id
JOIN schicht s ON s.anlage_id = f.anlage_id
GROUP BY f.anlage_id, a.anlage_bezeichnung, s.schicht_datum, f.noetige_mitarbeiter
ORDER BY s.schicht_datum, a.anlage_bezeichnung;