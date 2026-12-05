SELECT te.themenwelt_name,
       COUNT(ge.anlage_id) AS anz_gehege,
       COUNT(f.anlage_id)  AS anz_fahrgeschaefte,
       COUNT(ga.anlage_id) AS anz_gastro,
       (SELECT COUNT(ti2.tier_id)
        FROM tier ti2
        JOIN anlage a2 ON ti2.gehege_id = a2.anlage_id
        WHERE a2.themenwelt_id = te.themenwelt_id
          AND ti2.abgangsdatum IS NULL) AS anz_tiere,
       (SELECT COALESCE(SUM(ga2.sitzplaetze), 0)
        FROM gastronomie ga2
        JOIN anlage a3 ON ga2.anlage_id = a3.anlage_id
        WHERE a3.themenwelt_id = te.themenwelt_id) AS gastro_sitzplaetze
FROM themenwelt te
LEFT JOIN anlage a ON te.themenwelt_id = a.themenwelt_id
LEFT JOIN gehege ge ON ge.anlage_id = a.anlage_id
LEFT JOIN fahrgeschaeft f ON f.anlage_id = a.anlage_id
LEFT JOIN gastronomie ga ON ga.anlage_id = a.anlage_id
GROUP BY te.themenwelt_id, te.themenwelt_name
ORDER BY te.themenwelt_id;