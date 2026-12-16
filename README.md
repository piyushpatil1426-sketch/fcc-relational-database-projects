# fcc-relational-database-projects
A collection of PostgreSQL schemas, Bash ETL pipelines, and interactive CLI utilities built for database design, normalization, and shell automation.
# PostgreSQL & Bash Automation

A structured collection of relational database schemas, automated CSV ETL pipelines, and interactive command-line utilities built using **PostgreSQL**, **Bash**, and **Git**. 

This repository houses the five core database engineering projects completed during the freeCodeCamp Relational Database curriculum, focusing on schema normalization (1NF–3NF), referential integrity, and shell-driven database operations.

## Projects Included

| Folder | Project | Core Focus | Key Files |
| :--- | :--- | :--- | :--- |
| `01-celestial-bodies` | **Celestial Bodies Database** | Multi-table relational schema design, primary/foreign key constraints, and data types | `universe.sql` |
| `02-world-cup-etl` | **World Cup ETL & Analytics** | Automated CSV parsing and bulk data ingestion into PostgreSQL via Bash, paired with analytical SQL queries | `insert_data.sh`, `queries.sh`, `worldcup.sql` |
| `03-salon-scheduler` | **Salon Appointment Scheduler** | Interactive terminal booking CLI with customer lookup, service validation, and persistent scheduling | `salon.sh`, `salon.sql` |
| `04-periodic-table-cli` | **Periodic Table Lookup CLI** | Database refactoring, 3NF schema normalization, and command-line argument querying | `element.sh`, `periodic_table.sql` |
| `05-number-guessing-game` | **Number Guessing Game** | Stateful CLI game tracking player profiles, games played, and best scores in PostgreSQL | `number_guess.sh`, `number_guess.sql` |

## Tech Stack
* **Database:** PostgreSQL (`psql`)
* **Scripting:** Bash (`#!/bin/bash`)
* **Version Control:** Git
