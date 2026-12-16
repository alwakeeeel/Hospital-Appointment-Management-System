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
