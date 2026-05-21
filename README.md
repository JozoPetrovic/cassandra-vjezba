

Ovaj repozitorij sadrži rješenje laboratorijske vježbe za modeliranje i implementaciju distribuirane baze podataka u **Apache Cassandri**. Sustav simulira backend platforme za online tečajeve, fokusirajući se na optimizaciju podatkovnog modela prema specifičnim pristupnim obrascima (Query-driven design).


queries.cql – Kompletna, strukturirana i komentirana skripta sa svim CQL upitima. Sadrži definicije tablica (Tecaj, Upis, Lekcija), inicijalne podatke (5 tečajeva, 10 upisa, 15 lekcija) te testne upite (SELECT, UPDATE, TTL, agregacije i Materialized View).
* ODGOVORI.md – Dokumentacija s teorijskim objašnjenjima mehanizama Cassandre (Tombstones, Compaction, Secondary Index vs. Materialized View) te detaljnim obrazloženjem dizajna primarnih ključeva za ovaj projekt.
*   screenshots/– Mapa koja sadrži slikovne dokaze (screenshots) uspješno izvršenih naredbi i specifičnih serverskih odgovora iz cqlsh terminala.


Projekt je pripremljen za brzo pokretanje unutar izoliranog **Docker** okruženja. Slijedite korake u nastavku:

Korak 1: Pokretanje Cassandra kontejnera
Otvorite svoj terminal i pokrenite službenu Cassandru naredbom:
```bash
docker run --name cassandra-vjezba -p 9042:9042 -d cassandra:latest