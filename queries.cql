
 1. DIO VJEŽBE: PROIZVODI I NARUDŽBE (Prethodni zadaci)

 Korak 1: Priprema podloge za LWT testiranje (Unos testnog proizvoda)
Koristimo ispravan naziv stupca 'id' umjesto 'proizvod_id'
INSERT INTO proizvodi (id, naziv, cijena) 
VALUES (55555555-5555-5555-5555-555555555555, 'Testni Proizvod', 49.99);

 Korak 2: Pokušaj LWT upisa s postojećim UUID-om (Očekivano: [applied] = False)
INSERT INTO proizvodi (id, naziv, cijena) 
VALUES (55555555-5555-5555-5555-555555555555, 'Novi Proizvod', 99.99) 
IF NOT EXISTS;

Korak 3: Brisanje jedne specifične narudžbe i potvrda brisanja
DELETE FROM narudzbe 
WHERE korisnik_id = 22222222-2222-2222-2222-222222222222 
  AND created_at = '2026-05-21 16:08:07.887000+0000';

 Potvrda da je zapis obrisan (SELECT)
SELECT * FROM narudzbe WHERE korisnik_id = 22222222-2222-2222-2222-222222222222;

 Korak 4: Kreiranje Secondary Index-a na stupac 'dostupnost'
CREATE INDEX ON proizvodi (dostupnost);

 Izvršavanje SELECT upita koji koristi index (Otkriveno: tip je boolean)
SELECT * FROM proizvodi WHERE dostupnost = true;



 2. DIO VJEŽBE: ZAVRŠNI ZADATAK (Platforma za online tečajeve)


Zadatak 1: Kreiranje tablica s ispravnim Composite Primary Key dizajnom

Tablica Tecaj: Jednostavan primarni ključ za dohvaćanje po ID-u tečaja
CREATE TABLE tecaj (
    tecaj_id UUID,
    naziv text,
    instruktor text,
    kategorija text,
    cijena decimal,
    trajanje_sati int,
    PRIMARY KEY (tecaj_id)
);

Tablica Upis: student_id (Partition Key), tecaj_id (Clustering Column)
CREATE TABLE upis (
    student_id UUID,
    tecaj_id UUID,
    datum_upisa timestamp,
    napredak int,
    status text,
    PRIMARY KEY (student_id, tecaj_id)
);

Tablica Lekcija: tecaj_id (Partition Key), redni_broj (Clustering Column za sortiranje)
CREATE TABLE lekcija (
    tecaj_id UUID,
    redni_broj int,
    naslov text,
    trajanje_min int,
    sadrzaj_url text,
    PRIMARY KEY (tecaj_id, redni_broj)
) WITH CLUSTERING ORDER BY (redni_broj ASC);


 Zadatak 2: INSERT upiti (5 tečajeva, 10 upisa, 15 lekcija)
Napomena: Koriste se valjani heksadecimalni UUID-ovi za studente (b1111111-...)

 Unos 5 tečajeva
INSERT INTO tecaj (tecaj_id, naziv, instruktor, kategorija, cijena, trajanje_sati) 
VALUES (a1111111-1111-1111-1111-111111111111, 'Uvod u Cassandru', 'Ivan Horvat', 'Baze podataka', 49.99, 12);

INSERT INTO tecaj (tecaj_id, naziv, instruktor, kategorija, cijena, trajanje_sati) 
VALUES (a2222222-2222-2222-2222-222222222222, 'Napredni PostgreSQL', 'Marija Banić', 'Baze podataka', 79.99, 20);

INSERT INTO tecaj (tecaj_id, naziv, instruktor, kategorija, cijena, trajanje_sati) 
VALUES (a3333333-3333-3333-3333-333333333333, 'Python za Početnike', 'Ana Kovač', 'Programiranje', 29.99, 15);

INSERT INTO tecaj (tecaj_id, naziv, instruktor, kategorija, cijena, trajanje_sati) 
VALUES (a4444444-4444-4444-4444-444444444444, 'Razvoj Web Aplikacija', 'Ivan Horvat', 'Programiranje', 99.99, 30);

INSERT INTO tecaj (tecaj_id, naziv, instruktor, kategorija, cijena, trajanje_sati) 
VALUES (a5555555-5555-5555-5555-555555555555, 'Dizajn Korisničkog Sučelja', 'Luka Teški', 'Dizajn', 39.99, 10);

Unos 10 upisa za 3 različita studenta
Student 1
INSERT INTO upis (student_id, tecaj_id, datum_upisa, napredak, status) VALUES (b1111111-1111-1111-1111-111111111111, a1111111-1111-1111-1111-111111111111, '2026-05-01 10:00:00+0000', 45, 'aktivno');
INSERT INTO upis (student_id, tecaj_id, datum_upisa, napredak, status) VALUES (b1111111-1111-1111-1111-111111111111, a2222222-2222-2222-2222-222222222222, '2026-05-02 11:30:00+0000', 10, 'aktivno');
INSERT INTO upis (student_id, tecaj_id, datum_upisa, napredak, status) VALUES (b1111111-1111-1111-1111-111111111111, a3333333-3333-3333-3333-333333333333, '2026-05-03 09:15:00+0000', 100, 'zavrseno');
INSERT INTO upis (student_id, tecaj_id, datum_upisa, napredak, status) VALUES (b1111111-1111-1111-1111-111111111111, a4444444-4444-4444-4444-444444444444, '2026-05-04 14:00:00+0000', 0, 'aktivno');

Student 2
INSERT INTO upis (student_id, tecaj_id, datum_upisa, napredak, status) VALUES (b2222222-2222-2222-2222-222222222222, a1111111-1111-1111-1111-111111111111, '2026-05-05 16:20:00+0000', 80, 'aktivno');
INSERT INTO upis (student_id, tecaj_id, datum_upisa, napredak, status) VALUES (b2222222-2222-2222-2222-222222222222, a3333333-3333-3333-3333-333333333333, '2026-05-06 18:00:00+0000', 100, 'zavrseno');
INSERT INTO upis (student_id, tecaj_id, datum_upisa, napredak, status) VALUES (b2222222-2222-2222-2222-222222222222, a5555555-5555-5555-5555-555555555555, '2026-05-07 12:00:00+0000', 25, 'aktivno');

Student 3
INSERT INTO upis (student_id, tecaj_id, datum_upisa, napredak, status) VALUES (b3333333-3333-3333-3333-333333333333, a2222222-2222-2222-2222-222222222222, '2026-05-08 08:00:00+0000', 95, 'aktivno');
INSERT INTO upis (student_id, tecaj_id, datum_upisa, napredak, status) VALUES (b3333333-3333-3333-3333-333333333333, a4444444-4444-4444-4444-444444444444, '2026-05-09 19:45:00+0000', 50, 'aktivno');
INSERT INTO upis (student_id, tecaj_id, datum_upisa, napredak, status) VALUES (b3333333-3333-3333-3333-333333333333, a5555555-5555-5555-5555-555555555555, '2026-05-10 11:00:00+0000', 0, 'aktivno');
Unos 15 lekcija (3 lekcije po tečaju)
Lekcije za Tečaj 1
INSERT INTO lekcija (tecaj_id, redni_broj, naslov, trajanje_min, sadrzaj_url) VALUES (a1111111-1111-1111-1111-111111111111, 1, 'Uvod u NoSQL arhitekturu', 15, 'http://video.com/c1_1');
INSERT INTO lekcija (tecaj_id, redni_broj, naslov, trajanje_min, sadrzaj_url) VALUES (a1111111-1111-1111-1111-111111111111, 2, 'Instalacija i cqlsh', 20, 'http://video.com/c1_2');
INSERT INTO lekcija (tecaj_id, redni_broj, naslov, trajanje_min, sadrzaj_url) VALUES (a1111111-1111-1111-1111-111111111111, 3, 'Modeliranje podataka', 35, 'http://video.com/c1_3');
Lekcije za Tečaj 2
INSERT INTO lekcija (tecaj_id, redni_broj, naslov, trajanje_min, sadrzaj_url) VALUES (a2222222-2222-2222-2222-222222222222, 1, 'MVCC i ACID koncepti', 25, 'http://video.com/c2_1');
INSERT INTO lekcija (tecaj_id, redni_broj, naslov, trajanje_min, sadrzaj_url) VALUES (a2222222-2222-2222-2222-222222222222, 2, 'Optimizacija indeksa', 30, 'http://video.com/c2_2');
INSERT INTO lekcija (tecaj_id, redni_broj, naslov, trajanje_min, sadrzaj_url) VALUES (a2222222-2222-2222-2222-222222222222, 3, 'Replikacija podataka', 40, 'http://video.com/c2_3');

Lekcije za Tečaj 3
INSERT INTO lekcija (tecaj_id, redni_broj, naslov, trajanje_min, sadrzaj_url) VALUES (a3333333-3333-3333-3333-333333333333, 1, 'Sintaksa i Varijable', 10, 'http://video.com/c3_1');
INSERT INTO lekcija (tecaj_id, redni_broj, naslov, trajanje_min, sadrzaj_url) VALUES (a3333333-3333-3333-3333-333333333333, 2, 'Petlje i Uvjeti', 15, 'http://video.com/c3_2');
INSERT INTO lekcija (tecaj_id, redni_broj, naslov, trajanje_min, sadrzaj_url) VALUES (a3333333-3333-3333-3333-333333333333, 3, 'Funkcije i Moduli', 25, 'http://video.com/c3_3');

Lekcije za Tečaj 4
INSERT INTO lekcija (tecaj_id, redni_broj, naslov, trajanje_min, sadrzaj_url) VALUES (a4444444-4444-4444-4444-444444444444, 1, 'Uvod u HTTP i REST', 15, 'http://video.com/c4_1');
INSERT INTO lekcija (tecaj_id, redni_broj, naslov, trajanje_min, sadrzaj_url) VALUES (a4444444-4444-4444-4444-444444444444, 2, 'Kreiranje API-ja', 30, 'http://video.com/c4_2');
INSERT INTO lekcija (tecaj_id, redni_broj, naslov, trajanje_min, sadrzaj_url) VALUES (a4444444-4444-4444-4444-444444444444, 3, 'Rad s Frontendom', 45, 'http://video.com/c4_3');

Lekcije za Tečaj 5
INSERT INTO lekcija (tecaj_id, redni_broj, naslov, trajanje_min, sadrzaj_url) VALUES (a5555555-5555-5555-5555-555555555555, 1, 'Osnove tipografije', 12, 'http://video.com/c5_1');
INSERT INTO lekcija (tecaj_id, redni_broj, naslov, trajanje_min, sadrzaj_url) VALUES (a5555555-5555-5555-5555-555555555555, 2, 'Teorija boja', 18, 'http://video.com/c5_2');
INSERT INTO lekcija (tecaj_id, redni_broj, naslov, trajanje_min, sadrzaj_url) VALUES (a5555555-5555-5555-5555-555555555555, 3, 'Wireframing alati', 22, 'http://video.com/c5_3');


 Zadatak 3: Obavezni SELECT, UPDATE i TTL upiti

 3a) SELECT: Sve lekcije određenog tečaja sortirane po rednom broju (ASC po dizajnu)
SELECT * FROM lekcija WHERE tecaj_id = a1111111-1111-1111-1111-111111111111;

3b) SELECT: Svi tečajevi na koje je upisan određeni student (query po partition key-u)
SELECT * FROM upis WHERE student_id = b1111111-1111-1111-1111-111111111111;

 3c) UPDATE: Ažuriranje napretka studenta za određeni tečaj
UPDATE upis SET napredak = 65 
WHERE student_id = b1111111-1111-1111-1111-111111111111 
  AND tecaj_id = a1111111-1111-1111-1111-111111111111;

3d) TTL: Upis probnog pristupa koji automatski ističe za 7 dana (604800 sekundi)
INSERT INTO upis (student_id, tecaj_id, datum_upisa, napredak, status) 
VALUES (b1111111-1111-1111-1111-111111111111, a5555555-5555-5555-5555-555555555555, '2026-05-21 18:00:00+0000', 0, 'PROBNI_PRISTUP') 
USING TTL 604800;


Zadatak 4: Napredne strukture (Materialized View i Agregacije)

4a) Materialized View: narudzbe_po_kategoriji (za dohvat tečajeva po kategoriji)
Napomena: Može javiti "disabled" ovisno o cassandra.yaml postavkama
CREATE MATERIALIZED VIEW narudzbe_po_kategoriji AS
    SELECT kategorija, tecaj_id, naziv, instruktor, cijena, trajanje_sati
    FROM tecaj
    WHERE kategorija IS NOT NULL AND tecaj_id IS NOT NULL
    PRIMARY KEY (kategorija, tecaj_id);

 Testni upit za Materialized View
SELECT * FROM narudzbe_po_kategoriji WHERE kategorija = 'Baze podataka';

4b) Agregacijski upit 1: COUNT upisa po određenom studentu
SELECT COUNT(tecaj_id) FROM upis WHERE student_id = b1111111-1111-1111-1111-111111111111;

 4c) Agregacijski upit 2: AVG napretka po određenom studentu
SELECT AVG(napredak) FROM upis WHERE student_id = b1111111-1111-1111-1111-111111111111;