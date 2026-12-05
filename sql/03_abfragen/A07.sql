SELECT DISTINCT b.besucher_vorname,
       b.besucher_nachname,
       b.besucher_email
FROM besucher b
JOIN ticket t ON t.besucher_id = b.besucher_id
JOIN ticketart ta ON ta.ticketart_id = t.ticketart_id
WHERE ta.ticketart_titel = 'Saisonkarte'
  AND t.gueltig_bis BETWEEN DATE '2026-01-01' AND DATE '2026-12-31'
  AND NOT EXISTS (
        SELECT 1
        FROM ticket t2
        JOIN ticketart ta2 ON ta2.ticketart_id = t2.ticketart_id
        WHERE t2.besucher_id = b.besucher_id
          AND ta2.ticketart_titel = 'Saisonkarte'
          AND t2.gueltig_bis BETWEEN DATE '2027-01-01' AND DATE '2027-12-31'
      )
ORDER BY b.besucher_nachname;