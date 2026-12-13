# Pet Hotel Management Database System

## Project Description

A relational database system designed to manage pet hotel operations using an Enhanced Entity-Relationship (EER) model and Microsoft SQL Server.

## Technologies

- Microsoft SQL Server
- SQL Server Management Studio (SSMS)
- SQL / T-SQL
- Git and GitHub
- LaTeX / Overleaf

## Database Structure

- 18 relational tables
- 9 main entities
- 8 pet subclasses
- 12,846 synthetic data records
- 14 triggers
- 2 views

## EER Design

The Pet entity uses total and disjoint specialization with eight subclasses:

- Cat
- Dog
- Bird
- Rabbit
- Hamster
- Turtle
- Guinea Pig
- Ferret

The database includes primary keys, foreign keys, composite keys, unique constraints, check constraints and participation constraints.

## Features

- Owner and pet management
- Species and breed management
- Vaccination tracking
- Room and reservation management
- Reservation services
- Payment management
- Automatic pet subclass creation
- Data integrity validation
- SQL queries and data analysis
- Bulk data generation

## Project Files

| File | Description |
|---|---|
| sql/01_create_database.sql | Creates the database |
| sql/02_create_tables.sql | Creates tables and constraints |
| sql/03_insert_data.sql | Inserts initial sample data |
| sql/04_queries.sql | SQL queries and data analysis |
| sql/05_views.sql | Creates database views |
| sql/06_triggers.sql | Creates database triggers |
| sql/07_database_check.sql | Database verification |
| sql/08_generate_bulk_data.sql | Generates additional synthetic data |
| docs/eer-diagram.pdf | EER diagram |

## How to Run

Open SQL Server Management Studio (SSMS), connect to SQL Server and execute the scripts in the following order:

1. sql/01_create_database.sql
2. sql/02_create_tables.sql
3. sql/03_insert_data.sql
4. sql/05_views.sql
5. sql/06_triggers.sql
6. sql/08_generate_bulk_data.sql
7. sql/04_queries.sql
8. sql/07_database_check.sql

The scripts should be executed on a clean database.

## Expected Database Statistics

| Component | Count |
|---|---:|
| Tables | 18 |
| Records | 12846 |
| Pet subclasses | 8 |
| Triggers | 14 |
| Views | 2 |

All data is synthetic and was generated for educational and testing purposes.

## Author

Mehmet Ali Oter

Computer Engineering - Istanbul Arel University

Database Management Systems - Final Project

December 2026
