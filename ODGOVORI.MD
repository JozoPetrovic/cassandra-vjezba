ZADATAK 1 

Cassandra koristi nekoliko portova za različite vrste komunikacije, ali glavni port koji eksponira za klijentske aplikacije (klijentski port) je **9042**.

* Port 9042 (CQL Native Transport):** Ovo je primarni port koji služi za komunikaciju između klijentskih aplikacija (upita iz aplikacija, drivera) ili alata poput cqlsh i Cassandra čvora. Koristi binarni protokol koji je brz i učinkovit.

Neo4j dolazi s ugrađenim sučeljem "Neo4j Browser" jer je graf baza podataka gdje su vizualizacija čvorova, veza (odnosa) i grafičko pretraživanje ključni za razumijevanje strukture podataka. 

Cassandra nema takvo nativno web sučelje iz sljedećih razloga:

ZADATAK 2

Izbor partition key-a je kritičan jer on određuje na koji će se čvor (fizički server) podaci spremiti i kako će se rasporediti unutar klastera. Ako svi zapisi imaju isti partition key, svi podaci završavaju na jednom jedinom čvoru, čime se u potpunosti gube prednosti distribuiranog sustava. To dovodi do takozvanog **"hot partition"** problema, gdje jedan server postaje preopterećen procesiranjem svih upita i ponestaje mu diskovnog prostora, dok ostali čvorovi u klasteru stoje neiskorišteni. 


ZADATAK 4 

1. Cassandra portovi i svrha
Glavni klijentski port koji Cassandra eksponira je 9042 (CQL Native Transport). On služi za komunikaciju između baze podataka i klijentskih aplikacija, drivera ili alata poput cqlsh preko brzog binarnog protokola. Osim njega, Cassandra interno koristi port 7000 za međusobnu komunikaciju čvorova u klasteru (Gossip protokol) te port 7199 za nadzor i upravljanje čvorom pomoću JMX alata.

2. Zašto nema web sučelje kao Neo4j?
Neo4j je graf baza podataka u kojoj je vizualizacija čvorova i veza ključna za rad, dok je Cassandra NoSQL baza dizajnirana isključivo za ekstremnu brzinu i masovni horizontalni doseg. Ugrađivanje web poslužitelja u svaki čvor Cassandre nepotrebno bi trošilo dragocjene resurse (RAM i CPU) koji su potrebni za stabilnost i brzi upis podataka. Budući da su svi čvorovi u Cassandri ravnopravni, grafičko sučelje bi zakompliciralo njezinu decentraliziranu arhitekturu, pa je taj dio prepušten naprednim vanjskim alatima poput DBeavera.

3. Važnost partition key-a i "hot partition" problem
Izbor partition key-a je kritičan jer on izravno određuje na koji će se fizički čvor u klasteru podaci spremiti i kako će se rasporediti. Ako svi zapisi imaju isti partition key, svi podaci završavaju na jednom jedinom čvoru, čime se potpuno gube prednosti distribuiranog sustava. To uzrokuje "hot partition" problem u kojem taj jedan server postaje preopterećen obradom svih upita i ostaje bez diskovnog prostora, dok ostali čvorovi stoje potpuno neiskorišteni.

4. Problem s ALLOW FILTERING u produkciji
Korištenje ALLOW FILTERING u produkciji je izrazito opasno jer prisiljava Cassandru da skenira apsolutno sve podatke na svim čvorovima kako bi pronašla tražene zapise. Budući da podaci u tablici nisu indeksirani niti particionirani po tom specifičnom stupcu, baza mora raditi teški "full table scan". S rastom količine podataka ovaj upit drastično ruši performanse, troši previše mrežnog prometa i procesorske snage te neizbježno dovodi do rušenja sustava ili timeout grešaka.

U CQL WHERE upitima, partition key je obavezan jer Cassandra pomoću njega odmah locira specifični čvor na kojem se podaci nalaze, dok clustering column služi isključivo za naknadno filtriranje i sortiranje podataka unutar te već pronađene particije. Zbog toga je u našoj vježbi upit WHERE korisnik_id = ... ORDER BY created_at ASC potpuno ispravan jer smo prvo zaključali particiju (korisnik_id), dok bi direktan upit samo nad clustering stupcem (WHERE created_at > ...) bez definiranog korisnika bacio grešku.

ZADATAK 5

Tombstone je posebna oznaka (marker) kojom Cassandra prepisuje podatak prilikom izvršavanja DELETE naredbe jer zbog svoje arhitekture (pisanja isključivo unaprijed na disk) baza ne može odmah fizički obrisati stari zapis. Podaci se ne brišu trenutačno kako bi se omogućilo da svi čvorovi u klasteru sinkroniziraju informaciju o brisanju, a potpuno fizičko uklanjanje s diska obavlja se tek tijekom procesa Compaction-a (zbijanja) nakon što istekne definirano sigurnosno vrijeme (parametar gc_grace_seconds).

ZADATAK 6

Secondary Index je najbolji za stupce s niskom kardinalnošću (malo unikatnih vrijednosti, poput statusa ili dostupnosti) jer pretragu obavlja na razini postojećih čvorova bez dupliciranja podataka. S druge strane, Materialized View se koristi za stupce s visokom kardinalnošću (mnogo unikatnih vrijednosti) jer Cassandra u pozadini kreira potpuno novu tablicu s drukčijim primarnim ključem; primjerice, Secondary Index je odličan za filtriranje proizvoda po stupcu dostupnost (true/false), dok je Materialized View idealan ako želite brzo pretraživati narudžbe prema e-mail adresi kupca koja nije dio originalnog primarnog ključa.

ZADNJI ZADATAK

 Dokumentacija dizajna primarnih ključeva
Tablica tecaj: Primarni ključ je isključivo tecaj_id jer je pristupni obrazac dohvaćanje pojedinačnih informacija o određenom tečaju.
Tablica upis: Partition key je student_id jer želimo sve upise jednog studenta držati na istom čvoru radi efikasnog dohvaćanja svih njegovih tečajeva u jednom upitu. tecaj_id je clustering column koji osigurava jedinstvenost (student se na isti tečaj upisuje jednom).
Tablica lekcija: Partition key je tecaj_id što grupira sve lekcije jednog tečaja na istu particiju. redni_broj je clustering column koji osigurava jedinstvenost i automatski sortira lekcije uzlazno, što savršeno odgovara pristupnom obrascu "dohvati kurikulum tečaja po redu".

 Kada koristiti Cassandru umjesto PostgreSQL-a za platformu online tečajeva?
Korištenje Cassandre umjesto PostgreSQL-a za ovu platformu bilo bi opravdano u slučaju ekstremno velikog volumena podataka i potrebe za masovnom skalabilnošću, primjerice na globalnoj razini s milijunima aktivnih studenata koji istovremeno koriste sustav. Glavni pristupni obrazac koji Cassandru čini idealnom jest visoki intenzitet zapisivanja ("high write throughput"), specifično kod praćenja napretka korisnika u realnom vremenu (npr. spremanje točne sekunde svakog videa, analitika klikova i rješavanje kvizova svake sekunde), što bi brzo preopteretilo relacijsku bazu zbog zaključavanja redaka. 

Relacijskim pristupom u PostgreSQL-u bilo bi iznimno teško i kompleksno riješiti problem niske latencije pri globalnoj distribuciji kroz više svjetskih podatkovnih centara (Multi-Region active-active), gdje Cassandra briljira kroz svoju arhitekturu bez master čvora. Također, značajka kao što je automatsko brisanje probnih pristupa nakon 7 dana u Cassandri se rješava elegantno na razini pohrane pomoću ugrađenog TTL (Time-To-Live) mehanizma, dok bi u PostgreSQL-u to zahtijevalo stalno pokretanje teških pozadinskih skripti (cron/worker poslova) koje dodatno opterećuju bazu i troše resurse kroz masovne DELETE operacije i popratni "bloat" tablica.