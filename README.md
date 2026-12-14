# Travel Agency Database System

[![SQL Server scripts](https://github.com/maria-rek/travel-agency-database/actions/workflows/sql-tests.yml/badge.svg)](https://github.com/maria-rek/travel-agency-database/actions/workflows/sql-tests.yml)

Relational database project modeling a travel agency management system using a normalized relational schema. The system includes trips, destinations, hotels, reservations, payments, transport, and tour guides.

---

## Project Overview

The schema supports:

- Destinations (country, region, city)
- Trips and their lifecycle (planned, active, archived)
- Trip terms with a seat pool and computed seat availability
- Accommodation variants (trip–hotel combinations)
- Reservations and participants
- Payment monitoring
- Tour guide assignment
- Transport management identified by natural transport numbers

The design focuses on data consistency and referential integrity.

**Technology:** Microsoft SQL Server (T-SQL), version 2016 SP1 or newer.

---

## Entity–Relationship Model

The database includes:

- Natural keys where appropriate (e.g., `Kod_wycieczki`, `Numer_transportu`)
- Composite primary key in `Zakwaterowanie` (`Kod_wycieczki`, `Id_hotelu`)
- Associative entities for M:N relationships
- Explicit mandatory and optional participation
- Specialization of personal data (`Dane_Osobowe` → `Klienci`, `Uczestnicy`)

### ERD Diagram

![ERD](ERD/diagram_erd.png)

### Table Glossary

Table and column names are in Polish:

| Table | Meaning |
|-------|---------|
| `Destynacje` | Destinations |
| `Wycieczki` | Trips in the offer |
| `Hotele` | Hotels |
| `Zakwaterowanie` | Accommodation variants: trip + hotel, length and price per person |
| `Terminy` | Trip terms (departures) with a seat pool and a tour guide |
| `Piloci` | Tour guides |
| `Transporty` | Transport connections (flights, trains, coaches) |
| `Dane_Osobowe` | Personal data (supertype) |
| `Klienci` | Clients who make reservations |
| `Uczestnicy` | Participants who travel |
| `Rezerwacje` | Reservations |
| `Platnosci` | Payments (one per reservation) |
| `Rezerwacje_Transporty` | Reservation ↔ transport (M:N) |
| `Rezerwacje_Uczestnicy` | Reservation ↔ participant (M:N) |

---

## Core Design Decisions

### Composite Primary Key – Accommodation

`Zakwaterowanie` uses a composite primary key: `(Kod_wycieczki, Id_hotelu)` to uniquely identify each trip–hotel combination.

### Natural Key – Transport

`Transporty` uses `Numer_transportu` as a natural primary key.

### Referential Integrity

The implementation includes:

- PRIMARY KEY and FOREIGN KEY constraints
- UNIQUE and NOT NULL constraints
- CHECK constraints for domain validation
- Enumerated status attributes
- Controlled cascading updates and deletes
- Indexes on foreign key columns

All relationships are enforced at the database level.

### Business Rules (Triggers)

Rules that span several rows or tables are enforced with triggers:

- `TR_Terminy_Kontrola` – the length of a term must match the accommodation variant's `Czas_trwania`, a tour guide cannot lead two overlapping terms, and a term's seat pool cannot drop below the number of booked participants.
- `TR_RezerwacjeUczestnicy_LimitMiejsc`, `TR_Rezerwacje_LimitMiejsc` – a term cannot get more participants than its seat pool (cancelled reservations do not count), also when a reservation is moved to another term or restored.

`Liczba_dostepnych_miejsc` is the seat pool of a term. Free seats are not updated by hand: the view `V_DostepnoscTerminow` computes them from active reservations. `SQL/triggers_test.sql` shows each rule rejecting invalid data.

### Controlled Simplifications

- Each trip term references exactly one accommodation variant.
- No pricing history or discount system is implemented.
- City names in transport records are assumed globally unique.
- Seat allocation is not modeled, and specific vehicles (e.g., coaches) are not assigned to terms.
- Transport dates are not validated against term dates.
- Term and reservation statuses are stored values, not derived from the current date.

---

## Normalization

The schema follows relational normalization principles and avoids partial and transitive dependencies. Two values are stored on purpose:

- `Rezerwacje.Cena_calkowita` keeps the price at booking time, so later price list changes do not affect existing reservations.
- `Terminy.Data_powrotu` can be derived from `Data_wyjazdu` and `Zakwaterowanie.Czas_trwania`; it is stored for simpler queries and kept consistent by a trigger.

---

## Sample Data

The sample data reflects the state in December 2026: the 2026 season is finished (terms completed or cancelled), and the 2027 season is open for booking. All people in the sample data are fictional.

Example result of query 3 in `SQL/zapytania.sql` (top clients by spending on completed trips):

| Imie | Nazwisko | Login | Liczba_Zrealizowanych_Wycieczek | Suma_Wydatkow |
|------|----------|-------|--------------------------------:|--------------:|
| Karolina | Kwiatkowska | karolina_k | 1 | 150000.00 |
| Tomasz | Kamiński | tomasz_k | 1 | 75000.00 |
| Julia | Kozłowska | julia_k | 1 | 40000.00 |

---

## Repository Structure

| File | Description |
|------|------------|
| `SQL/create.sql` | Database, schema (DDL), indexes, view and triggers |
| `SQL/insert.sql` | Sample data (DML) |
| `SQL/zapytania.sql` | Analytical queries |
| `SQL/scenariusze.sql` | Parameterized queries for the use-case scenarios from `ERD/analiza.md` |
| `SQL/triggers_test.sql` | Shows the business rules rejecting invalid data |
| `SQL/update_cascade.sql` | Cascade update example (rolled back) |
| `SQL/delete_cascade.sql` | Cascade delete example (rolled back) |
| `SQL/drop.sql` | Schema cleanup |
| `ERD/analiza.md` | Business analysis (in Polish) |
| `ERD/baza.erdc` | ERD model source file |
| `ERD/diagram_erd.png` | ERD diagram |
| `.github/workflows/sql-tests.yml` | Automated test run on SQL Server 2022 |

---

## Setup

Run the scripts in SQL Server Management Studio, VS Code with the MSSQL extension or `sqlcmd`, in this order:

1. `SQL/create.sql` – creates the `biuro_podrozy` database (Polish collation), tables, indexes, view and triggers
2. `SQL/insert.sql` – loads the sample data
3. `SQL/zapytania.sql` and `SQL/scenariusze.sql` – run the queries

The scripts are saved in UTF-8, so with `sqlcmd` add `-f 65001`:

```
sqlcmd -S localhost -E -f 65001 -i SQL/create.sql
sqlcmd -S localhost -E -f 65001 -i SQL/insert.sql
```

Optional:
- `SQL/triggers_test.sql`, `SQL/delete_cascade.sql` and `SQL/update_cascade.sql` demonstrate the rules and cascades; they do not change the data.
- `SQL/drop.sql` removes all objects.

### Automated Tests

GitHub Actions runs all scripts on SQL Server 2022 for every pull request and every push to `main`: it creates the schema, loads the sample data, checks that Polish characters are stored correctly, runs all queries, confirms that the business rules reject invalid data, and reloads everything after `drop.sql`.

---
Project for the *Database Systems* course (2025/2026) at Gdańsk University of Technology.
