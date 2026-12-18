# PostgreSQL & Bash Automation (`fcc-relational-database-projects`)

A structured collection of relational database schemas, automated CSV ETL pipelines, and interactive command-line utilities built using **PostgreSQL**, **Bash**, and **Git**.

This repository houses the five core database engineering projects completed during the freeCodeCamp Relational Database curriculum, focusing on schema normalization (1NF–3NF), referential integrity, and shell-driven database operations.

## Projects Included

| Folder | Project | Core Focus | Key Files |
| :--- | :--- | :--- | :--- |
| `01-celestial-bodies` | **Celestial Bodies Database** | Multi-table relational schema design, primary/foreign key constraints, and data types | `universe.sql` |
| `worldcup-database` | **World Cup ETL & Analytics** | Automated CSV parsing and bulk data ingestion into PostgreSQL via Bash, paired with analytical SQL queries | `insert_data.sh`, `queries.sh`, `worldcup.sql` |
| `salon-appointment-scheduler` | **Salon Appointment Scheduler** | Interactive terminal booking CLI with customer lookup, service validation, and persistent scheduling | `salon.sh`, `salon.sql` |
| `periodic_tables` | **Periodic Table Lookup CLI** | Database refactoring, 3NF schema normalization, and command-line argument querying | `element.sh`, `periodic_table.sql` |
| `number_guessing_game` | **Number Guessing Game** | Stateful CLI game tracking player profiles, games played, and best scores in PostgreSQL | `number_guess.sh`, `number_guess.sql` |

## Tech Stack
* **Database:** PostgreSQL (`psql`)
* **Scripting:** Bash (`#!/bin/bash`)
* **Version Control:** Git

## Local Setup

1. Ensure PostgreSQL is running and the `freecodecamp` role exists (or adjust `--username` in the scripts).
2. Restore any project database dump:
   ```bash
   psql -U postgres -f <project-folder>/<dump-file>.sql
   ```
3. Run the corresponding Bash script from inside its project folder (e.g., `./element.sh 1`, `./salon.sh`, `./number_guess.sh`). Note that `worldcup-database/insert_data.sh` expects `games.csv` in the `worldcup-database` directory.
