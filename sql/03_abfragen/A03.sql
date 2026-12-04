SELECT SUM(bp.bestellmenge * bp.stueckpreis) AS bestellkosten
FROM bestellung b
JOIN bestellposten bp ON bp.bestellung_id = b.bestellung_id
WHERE b.datum_aufgeben BETWEEN DATE '2026-11-01' AND DATE '2026-11-30'
  AND b.bestellung_status <> 'storniert';