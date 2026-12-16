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
