-- =============================================================
-- Kapitel 2.4: Datendefinition (PostgreSQL)
-- =============================================================

-- Bestehende Tabellen entfernen (umgekehrte Reihenfolge wegen Fremdschlüsseln)
DROP VIEW IF EXISTS personalkosten_august_2026; -- wird in A04 angelegt
DROP TABLE IF EXISTS bestellposten;
DROP TABLE IF EXISTS bestellung;
DROP TABLE IF EXISTS artikel;
DROP TABLE IF EXISTS schicht;
DROP TABLE IF EXISTS ticket;
DROP TABLE IF EXISTS mitarbeiter;
DROP TABLE IF EXISTS ticketart;
DROP TABLE IF EXISTS besucher;
DROP TABLE IF EXISTS tier;
DROP TABLE IF EXISTS tierart;
DROP TABLE IF EXISTS gastronomie;
DROP TABLE IF EXISTS fahrgeschaeft;
DROP TABLE IF EXISTS gehege;
DROP TABLE IF EXISTS anlage;
DROP TABLE IF EXISTS themenwelt;

CREATE TABLE themenwelt (
  themenwelt_id           INTEGER      PRIMARY KEY,
  themenwelt_name         VARCHAR(50)  NOT NULL UNIQUE,
  themenwelt_beschreibung VARCHAR(255),
  datum_eroeffnung        DATE
);

CREATE TABLE anlage (
  anlage_id            INTEGER      PRIMARY KEY,
  anlage_bezeichnung   VARCHAR(50)  NOT NULL,
  anlage_typ           VARCHAR(15)  NOT NULL,
  anlage_status        VARCHAR(15)  NOT NULL,
  datum_fertigstellung DATE,
  themenwelt_id        INTEGER      NOT NULL REFERENCES themenwelt (themenwelt_id)
);

CREATE TABLE gehege (
  anlage_id           INTEGER       PRIMARY KEY REFERENCES anlage (anlage_id),
  gehege_flaeche      NUMERIC(8,2)  NOT NULL,
  gehege_innenbereich BOOLEAN       NOT NULL,
  gehege_wasserbecken BOOLEAN       NOT NULL
);

CREATE TABLE fahrgeschaeft (
  anlage_id           INTEGER  PRIMARY KEY REFERENCES anlage (anlage_id),
  mindestgroesse      INTEGER,
  mindestalter        INTEGER,
  plaetze_pro_fahrt   INTEGER  NOT NULL,
  noetige_mitarbeiter INTEGER  NOT NULL,
  letzte_pruefung     DATE     NOT NULL
);

CREATE TABLE gastronomie (
  anlage_id   INTEGER      PRIMARY KEY REFERENCES anlage (anlage_id),
  gastro_art  VARCHAR(15)  NOT NULL,
  sitzplaetze INTEGER      NOT NULL,
  offen_von   TIME         NOT NULL,
  offen_bis   TIME         NOT NULL
);

CREATE TABLE tierart (
  tierart_id           INTEGER       PRIMARY KEY,
  tierart_name         VARCHAR(50)   NOT NULL,
  wiss_name            VARCHAR(80)   NOT NULL UNIQUE,
  ernaehrungsweise     VARCHAR(15)   NOT NULL,
  mindestflaeche       NUMERIC(7,2)  NOT NULL,
  braucht_wasserbecken BOOLEAN       NOT NULL,
  gefaehrdet_stufe     VARCHAR(2)    NOT NULL,
  im_schutzprogramm    BOOLEAN       NOT NULL
);

CREATE TABLE tier (
  tier_id           INTEGER      PRIMARY KEY,
  tier_name         VARCHAR(30),
  tier_geschlecht   CHAR(1)      NOT NULL,
  tier_geburtsdatum DATE,
  ankunftsdatum     DATE         NOT NULL,
  abgangsdatum      DATE,
  tierart_id        INTEGER      NOT NULL REFERENCES tierart (tierart_id),
  gehege_id         INTEGER      NOT NULL REFERENCES gehege (anlage_id)
);

CREATE TABLE besucher (
  besucher_id           INTEGER       PRIMARY KEY,
  besucher_vorname      VARCHAR(30)   NOT NULL,
  besucher_nachname     VARCHAR(30)   NOT NULL,
  besucher_email        VARCHAR(100)  NOT NULL UNIQUE,
  besucher_telefon      VARCHAR(20),
  besucher_geburtsdatum DATE,
  besucher_foto_pfad    VARCHAR(255) NOT NULL
);

CREATE TABLE ticketart (
  ticketart_id    INTEGER       PRIMARY KEY,
  ticketart_titel VARCHAR(40)   NOT NULL UNIQUE,
  ticketart_preis NUMERIC(6,2)  NOT NULL,
  gueltigkeit     VARCHAR(6)    NOT NULL,
  min_personen    INTEGER       NOT NULL,
  nachweis_art    VARCHAR(40)   
);

CREATE TABLE mitarbeiter (
  mitarbeiter_id           INTEGER       PRIMARY KEY,
  mitarbeiter_vorname      VARCHAR(30)   NOT NULL,
  mitarbeiter_nachname     VARCHAR(30)   NOT NULL,
  mitarbeiter_geschlecht   CHAR(1),
  mitarbeiter_geburtsdatum DATE          NOT NULL,
  mitarbeiter_strasse      VARCHAR(50)   NOT NULL,
  mitarbeiter_plz          VARCHAR(5)    NOT NULL,
  mitarbeiter_ort          VARCHAR(40)   NOT NULL,
  mitarbeiter_email        VARCHAR(100)  NOT NULL UNIQUE,
  mitarbeiter_telefon      VARCHAR(20),
  mitarbeiter_foto_pfad    VARCHAR(255),
  rolle                    VARCHAR(15)   NOT NULL,
  stundenlohn              NUMERIC(5,2)  NOT NULL,
  eintrittsdatum           DATE          NOT NULL,
  ueberstunden_zuschlag    NUMERIC(5,2)  NOT NULL,
  stundenzahl_woche        NUMERIC(4,1)  NOT NULL
);

CREATE TABLE ticket (
  ticket_id       INTEGER       PRIMARY KEY,
  kaufart         VARCHAR(6)    NOT NULL,
  kaufdatum       DATE          NOT NULL,
  gueltig_ab      DATE          NOT NULL,
  gueltig_bis     DATE          NOT NULL,
  anzahl_personen INTEGER       NOT NULL,
  bezahlter_preis NUMERIC(7,2)  NOT NULL,
  ticketart_id    INTEGER       NOT NULL REFERENCES ticketart (ticketart_id),
  besucher_id     INTEGER       REFERENCES besucher (besucher_id),
  verkaeufer_id   INTEGER       REFERENCES mitarbeiter (mitarbeiter_id)
);

CREATE TABLE schicht (
  schicht_id         INTEGER  PRIMARY KEY,
  schicht_datum      DATE     NOT NULL,
  schicht_start      TIME     NOT NULL,
  schicht_ende       TIME     NOT NULL,
  mehrarbeit_min INTEGER  NOT NULL DEFAULT 0,
  mitarbeiter_id     INTEGER  NOT NULL REFERENCES mitarbeiter (mitarbeiter_id),
  anlage_id          INTEGER  NOT NULL REFERENCES anlage (anlage_id)
);

CREATE TABLE artikel (
  artikel_id        INTEGER       PRIMARY KEY,
  artikel_name      VARCHAR(60)   NOT NULL UNIQUE,
  artikel_kategorie VARCHAR(15)   NOT NULL,
  artikel_einheit   VARCHAR(6)    NOT NULL,
  artikel_preis     NUMERIC(7,2)  NOT NULL
);

CREATE TABLE bestellung (
  bestellung_id     INTEGER      PRIMARY KEY,
  lieferant         VARCHAR(60)  NOT NULL,
  datum_aufgeben    DATE         NOT NULL,
  datum_lieferung   DATE,
  bestellung_status VARCHAR(10)  NOT NULL,
  mitarbeiter_id    INTEGER      NOT NULL REFERENCES mitarbeiter (mitarbeiter_id),
  anlage_id         INTEGER      NOT NULL REFERENCES anlage (anlage_id)
);

CREATE TABLE bestellposten (
  bestellung_id INTEGER       NOT NULL REFERENCES bestellung (bestellung_id),
  artikel_id    INTEGER       NOT NULL REFERENCES artikel (artikel_id),
  bestellmenge  NUMERIC(7,2)  NOT NULL,
  stueckpreis   NUMERIC(7,2)  NOT NULL,
  PRIMARY KEY (bestellung_id, artikel_id)
);