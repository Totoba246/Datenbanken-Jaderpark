-- =============================================================
-- Kapitel 2.4: Datendefinition (PostgreSQL)
-- BEISPIEL – wird durch das echte Modell ersetzt
-- =============================================================

DROP TABLE IF EXISTS gehege CASCADE;
DROP TABLE IF EXISTS themenbereich CASCADE;

CREATE TABLE themenbereich (
  themenbereich_id INTEGER      PRIMARY KEY,
  name             VARCHAR(50)  NOT NULL UNIQUE,
  beschreibung     VARCHAR(255)
);

CREATE TABLE gehege (
  gehege_id        INTEGER       PRIMARY KEY,
  bezeichnung      VARCHAR(50)   NOT NULL,
  flaeche_m2       NUMERIC(8,2)  NOT NULL CHECK (flaeche_m2 > 0),
  themenbereich_id INTEGER       NOT NULL
    REFERENCES themenbereich (themenbereich_id)
);
