SELECT b.bestellung_id,
       b.lieferant,
       a.anlage_bezeichnung,
       m.mitarbeiter_vorname,
       m.mitarbeiter_nachname,
       b.datum_aufgeben
FROM bestellung b
JOIN anlage a ON b.anlage_id = a.anlage_id
JOIN mitarbeiter m ON m.mitarbeiter_id = b.mitarbeiter_id
WHERE b.bestellung_status = 'offen'
ORDER BY b.datum_aufgeben ASC;