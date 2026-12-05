-- =============================================================
-- Kapitel 2.5: Daten einfügen (PostgreSQL)
-- Namen von Themenwelten, Anlagen, Tieren und Tierarten: www.jaderpark.de
-- Flächen, Termine, Preise (außer Saisonkarte) und Personen: fiktive Testdaten
-- =============================================================

INSERT INTO themenwelt (themenwelt_id, themenwelt_name, themenwelt_beschreibung, datum_eroeffnung) VALUES
  (1, 'Okavango Delta', 'Afrikanisch gestalteter Bereich mit Wildwasserbahn', NULL),
  (2, 'Löwenpalast', 'Familienspielplatz und Löwenanlage', NULL),
  (3, 'Grizzly Adventures', 'Goldgräber-Welt mit Kletteranlage und Wasserspielplatz', NULL),
  (4, 'Lütjes Moor', 'Moorlandschaft mit der Torfschleuder', NULL),
  (5, 'Jaderhof', 'Bauernhof-Bereich mit Streichelzoo', NULL);

INSERT INTO anlage (anlage_id, anlage_bezeichnung, anlage_typ, anlage_status, datum_fertigstellung, themenwelt_id) VALUES
  (101, 'Löwenanlage', 'Gehege', 'geöffnet', NULL, 2),
  (102, 'Afrikaanlage', 'Gehege', 'geöffnet', NULL, 1),
  (103, 'Südamerika-Anlage', 'Gehege', 'geöffnet', '2022-05-01', 4),
  (104, 'Katta-Anlage', 'Gehege', 'geöffnet', NULL, 1),
  (105, 'Streichelzoo', 'Gehege', 'geöffnet', NULL, 5),
  (201, 'Ziegelblitz', 'Fahrgeschaeft', 'geöffnet', NULL, 5),
  (202, 'Torfschleuder', 'Fahrgeschaeft', 'geöffnet', '2026-07-01', 4),
  (203, 'Okavango River', 'Fahrgeschaeft', 'geöffnet', NULL, 1),
  (204, 'Holzwurm-Achterbahn', 'Fahrgeschaeft', 'geöffnet', NULL, 3),
  (205, 'Kanufahrt', 'Fahrgeschaeft', 'geschlossen', NULL, 4),
  (301, 'Flamingo-Oase', 'Gastronomie', 'geöffnet', NULL, 1),
  (302, 'Lindencafe', 'Gastronomie', 'geöffnet', NULL, 1),
  (303, 'Sally''s Futterstall', 'Gastronomie', 'geöffnet', NULL, 5),
  (304, 'Leckerli', 'Gastronomie', 'geöffnet', NULL, 2),
  (305, 'Betty''s Saloon', 'Gastronomie', 'geöffnet', NULL, 3);

INSERT INTO gehege (anlage_id, gehege_flaeche, gehege_innenbereich, gehege_wasserbecken) VALUES
  (101, 1100.00, TRUE, FALSE),
  (102, 20000.00, TRUE, FALSE),
  (103, 4000.00, TRUE, TRUE),
  (104, 50.00, TRUE, FALSE),
  (105, 600.00, FALSE, FALSE);

INSERT INTO fahrgeschaeft (anlage_id, mindestgroesse, mindestalter, plaetze_pro_fahrt, noetige_mitarbeiter, letzte_pruefung) VALUES
  (201, 120, 6, 20, 2, '2025-12-18'),
  (202, 120, 6, 12, 1, '2026-06-20'),
  (203, 140, 10, 8, 3, '2026-02-10'),
  (204, 130, 7, 16, 2, '2026-03-05'),
  (205, NULL, 3, 2, 1, '2025-04-01');

INSERT INTO gastronomie (anlage_id, gastro_art, sitzplaetze, offen_von, offen_bis) VALUES
  (301, 'Restaurant', 250, '10:00', '18:00'),
  (302, 'Restaurant', 60, '10:00', '18:00'),
  (303, 'Imbiss', 40, '10:30', '17:30'),
  (304, 'Imbiss', 30, '11:00', '17:00'),
  (305, 'Kiosk', 0, '10:00', '18:00');

INSERT INTO tierart (tierart_id, tierart_name, wiss_name, ernaehrungsweise, mindestflaeche, braucht_wasserbecken, gefaehrdet_stufe, im_schutzprogramm) VALUES
  (1, 'Afrikanischer Löwe', 'Panthera leo', 'Fleischfresser', 500.00, FALSE, 'VU', FALSE),
  (2, 'Giraffe', 'Giraffa camelopardalis', 'Pflanzenfresser', 1500.00, FALSE, 'VU', TRUE),
  (3, 'Katta', 'Lemur catta', 'Allesfresser', 30.00, FALSE, 'EN', FALSE),
  (4, 'Großer Ameisenbär', 'Myrmecophaga tridactyla', 'Fleischfresser', 400.00, FALSE, 'VU', TRUE),
  (5, 'Flachlandtapir', 'Tapirus terrestris', 'Pflanzenfresser', 300.00, TRUE, 'VU', FALSE);

INSERT INTO tier (tier_id, tier_name, tier_geschlecht, tier_geburtsdatum, ankunftsdatum, abgangsdatum, tierart_id, gehege_id) VALUES
  (1, 'Kibibi', 'w', NULL, '2022-06-01', NULL, 1, 101),
  (2, 'Swadi', 'w', NULL, '2015-05-12', NULL, 2, 102),
  (3, 'Pepita', 'w', NULL, '2019-09-03', NULL, 4, 103),
  (4, 'Percy', 'u', '2026-04-18', '2026-04-18', NULL, 3, 104),
  (5, 'Grover', 'u', '2026-04-18', '2026-04-18', NULL, 3, 104),
  (6, 'Anabeth', 'w', NULL, '2018-05-10', '2026-09-15', 3, 104);

INSERT INTO besucher (besucher_id, besucher_vorname, besucher_nachname, besucher_email, besucher_telefon, besucher_geburtsdatum, besucher_foto_pfad) VALUES
  (1, 'Anna', 'Meyer', 'anna.meyer@example.de', '+49 4454 123456', '1990-07-14', 'fotos/b1.jpg'),
  (2, 'Lukas', 'Schmidt', 'lukas.schmidt@example.de', NULL, '1985-02-03', 'fotos/b2.jpg'),
  (3, 'Fenja', 'Harms', 'fenja.harms@example.de', '+49 441 987654', '2012-09-30', 'fotos/b3.jpg'),
  (4, 'Luke', 'Castellan', 'tim.broetje@example.de', NULL, '1978-11-21', 'fotos/b4.jpg'),
  (5, 'Marie', 'Lüken', 'marie.lueken@example.de', '+49 4451 55555', '2001-04-08', 'fotos/b5.jpg');

INSERT INTO ticketart (ticketart_id, ticketart_titel, ticketart_preis, gueltigkeit, min_personen, nachweis_art) VALUES
  (1, 'Tageskarte Erwachsene', 32.50, 'Tag', 1, 'keiner'),
  (2, 'Tageskarte Kind', 28.50, 'Tag', 1, 'keiner'),
  (3, 'Tageskarte Schwerbehinderte', 26.00, 'Tag', 1, 'Schwerbehindertenausweis'),
  (4, 'Gruppenkarte', 27.00, 'Tag', 20, 'keiner'),
  (5, 'Saisonkarte', 104.00, 'Saison', 1, 'keiner');

INSERT INTO mitarbeiter (mitarbeiter_id, mitarbeiter_vorname, mitarbeiter_nachname, mitarbeiter_geschlecht, mitarbeiter_geburtsdatum, mitarbeiter_strasse, mitarbeiter_plz, mitarbeiter_ort, mitarbeiter_email, mitarbeiter_telefon, mitarbeiter_foto_pfad, rolle, stundenlohn, eintrittsdatum, ueberstunden_zuschlag, stundenzahl_woche) VALUES
  (1, 'Max', 'Mustermann', 'm', '1988-03-12', 'Am Deich 3', '26349', 'Jade', 'j.hinrichs@example.de', NULL, 'fotos/m1.jpg', 'Tierpflege', 17.40, '2014-04-01', 25.00, 39.0),
  (2, 'Lena', 'Gerdes', 'w', '1996-10-05', 'Lindenstraße 17', '26316', 'Varel', 'l.gerdes@example.de', '+49 4451 12345', 'fotos/m2.jpg', 'Tierpflege', 15.80, '2021-03-15', 25.00, 20.0),
  (3, 'Tobias', 'Janßen', 'm', '1979-06-28', 'Moorweg 8', '26349', 'Jade', 't.janssen@example.de', NULL, 'fotos/m3.jpg', 'Technik', 21.50, '2009-02-01', 25.00, 39.0),
  (4, 'Sabine', 'Oltmanns', 'w', '1970-01-19', 'Hauptstraße 44', '26180', 'Rastede', 's.oltmanns@example.de', '+49 4402 7777', NULL, 'Kasse', 14.50, '2018-03-20', 25.00, 30.0),
  (5, 'Mehmet', 'Kaya', 'm', '2000-12-02', 'Bahnhofstraße 2', '26316', 'Varel', 'm.kaya@example.de', NULL, NULL, 'Gastronomie', 14.20, '2023-04-01', 25.00, 39.0);

INSERT INTO ticket (ticket_id, kaufart, kaufdatum, gueltig_ab, gueltig_bis, anzahl_personen, bezahlter_preis, ticketart_id, besucher_id, verkaeufer_id) VALUES
  (1, 'Online', '2026-03-15', '2026-03-28', '2026-12-31', 1, 104.00, 5, 1, NULL),
  (2, 'Kasse', '2026-04-04', '2026-04-04', '2026-12-31', 1, 104.00, 5, 2, 4),
  (3, 'Online', '2026-05-10', '2026-05-10', '2026-12-31', 1, 104.00, 5, 3, NULL),
  (4, 'Online', '2026-11-27', '2027-01-01', '2027-12-31', 1, 89.00, 5, 4, NULL),
  (5, 'Kasse', '2026-06-20', '2026-06-20', '2026-12-31', 1, 104.00, 5, 5, 4),
  (6, 'Kasse', '2026-08-14', '2026-08-14', '2026-08-14', 2, 65.00, 1, NULL, 4),
  (7, 'Kasse', '2026-08-14', '2026-08-14', '2026-08-14', 1, 26.00, 3, NULL, 4),
  (8, 'Kasse', '2026-09-03', '2026-09-03', '2026-09-03', 22, 594.00, 4, NULL, 4);
  (9, 'Kasse', '2026-04-11', '2026-04-11', '2026-12-31', 1, 104.00, 5, 4, 4);

INSERT INTO schicht (schicht_id, schicht_datum, schicht_start, schicht_ende, mehrarbeit_min, mitarbeiter_id, anlage_id) VALUES
  (1, '2026-08-14', '09:00', '17:00', 30, 3, 201),
  (2, '2026-08-14', '07:00', '15:30', 45, 1, 102),
  (3, '2026-08-14', '07:00', '12:00', 0, 2, 104),
  (4, '2026-08-15', '07:00', '15:00', 0, 2, 104),
  (5, '2026-08-16', '10:00', '18:00', 60, 5, 301);

INSERT INTO artikel (artikel_id, artikel_name, artikel_kategorie, artikel_einheit, artikel_preis) VALUES
  (1, 'Hez', 'Futter', 'Ballen', 9.20),
  (2, 'Rindfleisch', 'Futter', 'kg', 6.80),
  (3, 'Insektenfutter', 'Futter', 'kg', 9.40),
  (4, 'Hobelspäne', 'Einstreu', 'Ballen', 7.50),
  (5, 'Desinfektionsmittel', 'Reinigung', 'Liter', 3.20);

INSERT INTO bestellung (bestellung_id, lieferant, datum_aufgeben, datum_lieferung, bestellung_status, mitarbeiter_id, anlage_id) VALUES
  (1, 'Heuhof Friesland', '2026-11-02', '2026-11-05', 'geliefert', 1, 102),
  (2, 'Landfleischerei Ammerland', '2026-11-20', NULL, 'offen', 1, 101),
  (3, 'Zoofutter Nord', '2026-11-25', NULL, 'offen', 2, 103),
  (4, 'Einstreu Weser', '2026-10-12', '2026-10-14', 'geliefert', 2, 105),
  (5, 'Hygieneservice Oldenburg', '2026-11-10', NULL, 'storniert', 5, 301);

INSERT INTO bestellposten (bestellung_id, artikel_id, bestellmenge, stueckpreis) VALUES
  (1, 1, 40.00, 8.90),
  (2, 2, 120.00, 6.80),
  (3, 3, 50.00, 9.40),
  (4, 4, 30.00, 7.50),
  (5, 5, 20.00, 3.20);