SELECT t.ticket_id,
       ta.ticketart_titel,
       ta.nachweis_art,
       t.gueltig_ab,
       t.gueltig_bis,
       CASE WHEN DATE '2026-08-14' BETWEEN t.gueltig_ab AND t.gueltig_bis
            THEN 'gültig'
            ELSE 'nicht gültig'
       END AS status
FROM ticket t
JOIN ticketart ta ON t.ticketart_id = ta.ticketart_id
WHERE t.ticket_id = 7;