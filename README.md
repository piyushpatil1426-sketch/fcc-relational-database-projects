# PostgreSQL & Bash Automation (`fcc-relational-database-projects`)

A structured collection of relational database schemas, automated CSV ETL pipelines, and interactive command-line utilities built using **PostgreSQL**, **Bash**, and **Git**.

This repository houses the five core database engineering projects completed during the freeCodeCamp Relational Database curriculum, focusing on schema normalization (1NF–3NF), referential integrity, and shell-driven database operations.

## Projects Included

| Folder | Project | Core Focus | Key Files |
| :--- | :--- | :--- | :--- |
| [`01-celestial-bodies`](./01-celestial-bodies/) | **Celestial Bodies Database** | Multi-table relational schema design, primary/foreign key constraints, and data types | [`universe.sql`](./01-celestial-bodies/universe.sql) |
| [`02-worldcup-database`](./02-worldcup-database/) | **World Cup ETL & Analytics** | Automated CSV parsing and bulk data ingestion into PostgreSQL via Bash, paired with analytical SQL queries | [`insert_data.sh`](./02-worldcup-database/insert_data.sh), [`queries.sh`](./02-worldcup-database/queries.sh), [`worldcup.sql`](./02-worldcup-database/worldcup.sql) |
| [`03-salon-appointment-scheduler`](./03-salon-appointment-scheduler/) | **Salon Appointment Scheduler** | Interactive terminal booking CLI with customer lookup, service validation, and persistent scheduling | [`salon.sh`](./03-salon-appointment-scheduler/salon.sh), [`salon.sql`](./03-salon-appointment-scheduler/salon.sql) |
| [`04-periodic-table`](./04-periodic-table/) | **Periodic Table Lookup CLI** | Database refactoring, 3NF schema normalization, and command-line argument querying | [`element.sh`](./04-periodic-table/element.sh), [`periodic_table.sql`](./04-periodic-table/periodic_table.sql) |
| [`05-number-guessing-game`](./05-number-guessing-game/) | **Number Guessing Game** | Stateful CLI game tracking player profiles, games played, and best scores in PostgreSQL | [`number_guess.sh`](./05-number-guessing-game/number_guess.sh), [`number_guess.sql`](./05-number-guessing-game/number_guess.sql) |

## Tech Stack

* **Database:** PostgreSQL (`psql`)
* **Scripting:** Bash (`#!/bin/bash`)
* **Tooling:** Docker Compose, GitHub Actions (Bash syntax, ShellCheck, and PostgreSQL smoke tests)

## Local Setup

### Option A: Using Docker Compose (Recommended)

1. Start PostgreSQL (automatically initializes the `freecodecamp` superuser role via [`docker/init-roles.sql`](./docker/init-roles.sql)):
   ```bash
   docker compose up -d
   ```
2. Restore all database dumps inside the container:
   ```bash
   for dump in \
     01-celestial-bodies/universe.sql \
     02-worldcup-database/worldcup.sql \
     03-salon-appointment-scheduler/salon.sql \
     04-periodic-table/periodic_table.sql \
     05-number-guessing-game/number_guess.sql; do
     docker compose exec -T postgres psql -U postgres -f "/workspace/$dump"
   done
   ```
3. Run any script from inside the container, for example:
   ```bash
   docker compose exec postgres bash -c "cd /workspace/04-periodic-table && ./element.sh H"
   ```

### Option B: Local PostgreSQL Installation

1. Ensure PostgreSQL is running and create the `freecodecamp` role expected by the SQL dumps and scripts:
   ```bash
   createuser -s freecodecamp
   # or inside psql:
   # CREATE ROLE freecodecamp WITH LOGIN SUPERUSER;
   ```
2. Restore any project database dump:
   ```bash
   psql -U postgres -f <project-folder>/<dump-file>.sql
   ```
3. Make the scripts executable and run them from inside their project folder:
   ```bash
   chmod +x <project-folder>/*.sh
   cd <project-folder>
   ./<script>.sh
   ```

> **Note on World Cup ETL:** [`02-worldcup-database/insert_data.sh`](./02-worldcup-database/insert_data.sh) expects a `games.csv` file in the `02-worldcup-database` directory with the header:
> `year,round,winner,opponent,winner_goals,opponent_goals`

## Sample CLI Usage

### Periodic Table Lookup (`04-periodic-table/element.sh`)

```text
$ ./element.sh 1
The element with atomic number 1 is Hydrogen (H). It's a nonmetal, with a mass of 1.008 amu. Hydrogen has a melting point of -259.1 celsius and a boiling point of -252.9 celsius.

$ ./element.sh he
The element with atomic number 2 is Helium (He). It's a nonmetal, with a mass of 4.0026 amu. Helium has a melting point of -272.2 celsius and a boiling point of -269 celsius.
```

### Salon Appointment Scheduler (`03-salon-appointment-scheduler/salon.sh`)

```text
$ ./salon.sh

~~~~~ MY SALON ~~~~~

Welcome to My Salon, how can I help you?

1) cut
2) color
3) perm
4) style
5) trim
1

What's your phone number?
555-0100

I don't have a record for that phone number, what's your name?
Alex

What time would you like your cut, Alex?
10:30

I have put you down for a cut at 10:30, Alex.
```
