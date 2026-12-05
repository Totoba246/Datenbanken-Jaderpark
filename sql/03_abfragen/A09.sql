SELECT a.anlage_bezeichnung,
       f.letzte_pruefung,
       CAST(f.letzte_pruefung + INTERVAL '1 year' AS DATE) AS faelligkeit
FROM fahrgeschaeft f
JOIN anlage a ON a.anlage_id = f.anlage_id
WHERE f.letzte_pruefung + INTERVAL '1 year' <= DATE '2027-03-01'
ORDER BY faelligkeit ASC;