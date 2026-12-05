SELECT a.anlage_bezeichnung,
       g.gehege_flaeche,
       COALESCE(SUM(ta.mindestflaeche), 0) AS benoetigt,
       CASE WHEN g.gehege_flaeche >= COALESCE(SUM(ta.mindestflaeche), 0)
            THEN 'erfüllt'
            ELSE 'nicht erfüllt'
       END AS ergebnis
FROM gehege g
JOIN anlage a ON a.anlage_id = g.anlage_id
LEFT JOIN tier t ON t.gehege_id = g.anlage_id
                AND t.abgangsdatum IS NULL
LEFT JOIN tierart ta ON ta.tierart_id = t.tierart_id
GROUP BY g.anlage_id, a.anlage_bezeichnung, g.gehege_flaeche
ORDER BY a.anlage_bezeichnung;