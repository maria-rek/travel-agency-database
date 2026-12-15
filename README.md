# Travel Agency Database

[![SQL Server scripts](https://github.com/maria-rek/travel-agency-database/actions/workflows/sql-tests.yml/badge.svg)](https://github.com/maria-rek/travel-agency-database/actions/workflows/sql-tests.yml)

Database for a travel agency, made for the Database Systems course at Gdańsk University of Technology (2025/2026). Built in Microsoft SQL Server (T-SQL).

It stores trips, destinations, hotels, trip dates, tour guides, transport, clients, reservations and payments.

![ERD](ERD/diagram_erd.png)

## What's inside

- normalized schema with primary and foreign keys, CHECK constraints and cascades
- triggers that block invalid data: a tour guide can't lead two trips at the same time, a departure can't be overbooked, and the trip length has to match the hotel stay
- a view that counts free seats from reservations that aren't cancelled
- sample data: the 2026 season is finished and 2027 is open for booking (all people are fictional)
- 10 analytical queries and 5 queries from the business analysis
- GitHub Actions runs all scripts on SQL Server 2022 on every push to main and on pull requests, and checks that the data loads correctly and the triggers reject bad data

Table names are in Polish. The main ones: Wycieczki (trips), Terminy (trip dates), Zakwaterowanie (trip + hotel), Piloci (tour guides), Rezerwacje (reservations), Platnosci (payments), Klienci (clients), Uczestnicy (participants).

## Files

| File | What it does |
|------|--------------|
| `SQL/create.sql` | database, tables, indexes, view and triggers |
| `SQL/insert.sql` | sample data |
| `SQL/zapytania.sql` | analytical queries |
| `SQL/scenariusze.sql` | queries from the business analysis |
| `SQL/triggers_test.sql` | shows the triggers rejecting bad data |
| `SQL/delete_cascade.sql`, `SQL/update_cascade.sql` | cascade examples (rolled back at the end) |
| `SQL/drop.sql` | removes all tables and views |
| `ERD/analiza.md` | business analysis (in Polish) |

## How to run

You need SQL Server 2016 SP1 or newer. Run the scripts in SSMS or VS Code (MSSQL extension) in this order:

1. `SQL/create.sql` (it also creates the `biuro_podrozy` database)
2. `SQL/insert.sql`
3. `SQL/zapytania.sql` and `SQL/scenariusze.sql`

To run everything again, start with `SQL/drop.sql`.

If you use sqlcmd, add `-f 65001`, because the files are saved in UTF-8.
