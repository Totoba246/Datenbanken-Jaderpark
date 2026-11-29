-- =============================================================
-- Kapitel 2.5: Daten einfügen (PostgreSQL)
-- BEISPIEL – wird durch das echte Modell ersetzt
-- =============================================================

INSERT INTO themenbereich (themenbereich_id, name, beschreibung) VALUES
  (1, 'Okavango Delta', 'Afrikanischer Themenbereich'),
  (2, 'Lütjes Moor', 'Moorlandschaft mit Torfschleuder'),
  (3, 'Löwenpalast', 'Großkatzen'),
  (4, 'Grizzly Adventures', 'Bären und Abenteuerspielplatz'),
  (5, 'Jaderhof', 'Bauernhof und Streichelzoo');

INSERT INTO gehege (gehege_id, bezeichnung, flaeche_m2, themenbereich_id) VALUES
  (1, 'Katta-Insel', 450.00, 1),
  (2, 'Capybara-Ufer', 600.00, 1),
  (3, 'Löwenanlage', 2500.00, 3),
  (4, 'Bärental', 3000.00, 4),
  (5, 'Ziegenweide', 800.00, 5);
