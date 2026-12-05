SELECT ta.tierart_name,
       SUM(CASE WHEN t.ankunftsdatum BETWEEN DATE '2026-01-01' AND DATE '2026-12-31'
                THEN 1 ELSE 0 END) AS zugaenge,
       SUM(CASE WHEN t.abgangsdatum BETWEEN DATE '2026-01-01' AND DATE '2026-12-31'
                THEN 1 ELSE 0 END) AS abgaenge,
       SUM(CASE WHEN t.ankunftsdatum BETWEEN DATE '2026-01-01' AND DATE '2026-12-31'
                THEN 1 ELSE 0 END)
     - SUM(CASE WHEN t.abgangsdatum BETWEEN DATE '2026-01-01' AND DATE '2026-12-31'
                THEN 1 ELSE 0 END) AS netto_zuwachs
FROM tierart ta
LEFT JOIN tier t ON t.tierart_id = ta.tierart_id
GROUP BY ta.tierart_id, ta.tierart_name
ORDER BY ta.tierart_id;