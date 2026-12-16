<<<<<<< HEAD
# Hospital Appointment System

A university Database 2 project implementing a hospital appointment database using Oracle SQL and PL/SQL.

> **Status:** Organized GitHub project scaffold based on the supplied team ZIP. The SQL files are preserved as submitted; this repository has not been validated by running against an Oracle Database. Review the execution notes and known issues before running scripts.

## Features

- Doctor, patient, appointment and appointment-audit tables
- Oracle users, roles and object privileges
- Appointment booking procedure with conflict checks
- Three PL/SQL functions
- Appointment report, aggregate query and views
- Audit trigger for appointment inserts and updates
- Blocking and deadlock demonstrations using multiple sessions

## Technology

- Oracle Database (version depends on your university/lab environment)
- Oracle SQL / PL/SQL
- Oracle SQL Developer or SQL*Plus

## Repository layout

```text
sql/          Organized implementation scripts, numbered by topic
 tests/       Function and procedure test scripts
 docs/        Design and execution documentation
 screenshots/ Evidence images supplied with the original ZIP
 archive/     Original member-submission files, preserved for traceability
```

## Getting started

1. Install/connect to an Oracle Database and open SQL Developer or SQL*Plus.
2. Read [`docs/execution-guide.md`](docs/execution-guide.md) before running anything.
3. Run user and role setup in the correct accounts (DBA, then MANAGER_USER, then USER1).
4. Build the schema and reference data as USER1.
5. Create the procedure and functions as USER1.
6. Grant USER2 the required object privileges after the relevant objects exist.
7. Insert appointment rows as USER2 and run the tests/reports.
8. Run blocking and deadlock demonstrations only in separate database sessions, following the dedicated guide.

## Important notes

- Do not execute every `.sql` file in one connection or as one user. Each file has a required database account and execution context.
- The original blocking and deadlock files are not turnkey demonstrations. Their statements must be coordinated manually across sessions; see the execution guide.
- The submitted sample appointment script and schema/data scripts contain assumptions about IDs and existing rows. Check those assumptions against the data actually inserted.
- Do not commit database passwords, private connection strings, wallet files, exports, or personal credentials.

## Documentation

- [Execution guide](docs/execution-guide.md)
- [Database design and ER diagram](docs/database-design.md)
- [Team contributions](docs/team-contributions.md)

## Team

Add the team members' names and GitHub usernames in `docs/team-contributions.md`.
=======
# Hospital Appointment Management System

A Database 2 university project developed using **Oracle Database, SQL, and PL/SQL**. The project demonstrates how to design and manage a hospital appointment database, handle user permissions, and manage transactions in a multi-user database environment.

## Project Overview

The system manages hospital appointments by maintaining information about doctors, patients, and their appointments.

It demonstrates important database concepts, including database design, relationships, constraints, user management, stored procedures, triggers, and transaction handling.

## Database Tables

The project is based on three main tables:

| Table | Description |
|---|---|
| `Doctors` | Stores doctors' information, specialties, and consultation fees. |
| `Patients` | Stores patients' information and contact details. |
| `Appointments` | Stores appointment details, including the doctor, patient, date, fee, and status. |

## Technologies Used

- **Oracle Database** – Relational database management system.
- **SQL** – Creating, querying, and modifying database data.
- **PL/SQL** – Implementing procedural database logic.
- **Oracle SQL Developer** – Writing and executing SQL and PL/SQL scripts.

## Features and Concepts Demonstrated

- **Database Design:** Creating tables and defining relationships using primary and foreign keys.
- **Constraints:** Using `PRIMARY KEY`, `FOREIGN KEY`, `NOT NULL`, `UNIQUE`, and `CHECK` constraints.
- **User Management:** Creating database users and managing roles and privileges.
- **Stored Procedures:** Implementing reusable database operations.
- **Triggers:** Automatically responding to database events such as inserting or updating appointments.
- **Transactions:** Demonstrating `COMMIT` and `ROLLBACK`.
- **Concurrency Control:** Demonstrating blocking when multiple users attempt to modify the same data.
- **Deadlocks:** Demonstrating situations where database sessions wait for each other and how Oracle detects them.

## Appointment Status

Appointments support the following statuses:

- `SCHEDULED`
- `COMPLETED`
- `CANCELLED`

## How to Run

1. Install and configure Oracle Database.
2. Open Oracle SQL Developer.
3. Connect using the appropriate database accounts.
4. Open the SQL scripts from the project folders.
5. Execute the scripts according to the project's setup and execution instructions.
6. Use separate database sessions when testing multi-user scenarios such as blocking and deadlocks.

**Note:** Some demonstrations require multiple connected database users or sessions to reproduce concurrent transactions.

## Project Purpose

The purpose of this project is to apply Database 2 concepts in a practical scenario and understand how Oracle handles database structure, security, procedural logic, transactions, and concurrent access.

---

**Course:** Database 2  
**Project:** Hospital Appointment Management System  
**Database:** Oracle Database
>>>>>>> d46270c82c39bff6a0477f4753b16566c2860824
