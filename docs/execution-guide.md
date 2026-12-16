# Oracle execution guide

This guide describes the intended order and account context. It is not a claim that the supplied scripts have been tested on your Oracle instance. Use a disposable/local schema first and take screenshots of successful outputs.

## Before you start

- You need an Oracle Database account with DBA-level permissions for the initial setup. SQL Developer alone is only a client; it does not install or provide a database server.
- Confirm the service name, host, port and Oracle version with your instructor/administrator.
- Open separate SQL Developer connections for `SYS`/DBA, `MANAGER_USER`, `USER1`, and `USER2` as needed.
- In SQL Developer, use **Run Script (F5)** for scripts containing SQL*Plus commands such as `SET SERVEROUTPUT ON` and PL/SQL blocks terminated by `/`. For individual statements, Ctrl+Enter is suitable.
- Passwords shown in the supplied user-creation script are demonstration credentials. Change them for any shared/real environment; never publish real credentials.

## Execution order and account

| Order | File | Connect as | Notes |
|---|---|---|---|
| 1 | `sql/01_user_setup/01_users_roles.sql` – DBA section | DBA / SYS | Run only the section marked `-- run as admin`. Connect with appropriate administrative privileges. |
| 2 | Same file – Manager section | `MANAGER_USER` | Run only the section marked `-- run as MANAGER_USER`. Creates USER1 and USER2 and grants USER1's system privileges. |
| 3 | Same file – USER1 section | `USER1` | Grants CREATE SESSION to USER2. |
| 4 | `sql/02_schema/01_create_sequences_and_tables.sql` | `USER1` | Creates sequences and tables. |
| 5 | `sql/02_schema/02_insert_doctors_and_patients.sql` | `USER1` | Inserts doctors and patients. Inspect the final SELECT statements; the submitted file has a missing semicolon and an extra semicolon in its final queries. |
| 6 | `sql/06_triggers/01_create_and_test_appointment_audit_trigger.sql` | `USER1` | Creates trigger and also inserts/updates a demonstration appointment. Running it more than once can create duplicate test data. |
| 7 | `sql/03_appointments/02_create_booking_procedure.sql` | `USER1` | Creates BOOK_APPOINTMENT and grants EXECUTE to USER2. |
| 8 | `sql/01_user_setup/03_object_privileges.sql` | `USER1` | Run after tables, sequence, log table and procedure exist. |
| 9 | `sql/01_user_setup/02_session_management.sql` | `MANAGER_USER` | Demonstrates locking/unlocking USER2 and querying the current Manager session. |
| 10 | `sql/03_appointments/01_insert_sample_appointments_user2.sql` | `USER2` | Inserts five appointment rows. This file inserts explicit fees and statuses; verify those values match the assignment's intended rules. |
| 11 | `sql/04_functions/01_create_functions.sql` | `USER1` | Creates the three functions. |
| 12 | `tests/functions/test_functions.sql` | `USER1` | Executes the function test queries. |
| 13 | `tests/procedures/test_booking_procedure.sql` | `USER2` | Run each test block separately and inspect expected errors. A failed block should not be followed by an unconditional COMMIT. |
| 14 | `sql/05_reports/01_appointment_report.sql` | `USER1` | Run with script output enabled. |
| 15 | `sql/05_reports/02_doctor_statistics.sql` | `USER1` | Runs the aggregate query. |
| 16 | `sql/05_reports/03_create_and_query_views.sql` | `USER1` | Creates and queries both views. |
| 17 | Blocking / deadlock scripts | Multiple sessions | Do not run as a single script. Follow the session notes below and review the supplied statements first. |

## Blocking demonstration: required session choreography

Open three independent connections: USER1, USER2 and an observer account allowed to query `V$SESSION` (for example MANAGER_USER if the grant is available).

1. Confirm appointment 101 exists and is not being used by another test.
2. In USER1, update appointment 101 and do **not** commit yet.
3. In USER2, issue an UPDATE against the same appointment row. This second statement should wait.
4. In the observer session, query `V$SESSION` for USER1 and USER2, including `SID`, `SERIAL#`, `EVENT` and `BLOCKING_SESSION`.
5. Commit in USER1. USER2's waiting statement should then finish; commit or roll back USER2 deliberately.

The supplied `14_blocking.sql` contains two UPDATE statements and two COMMIT statements in one file. That does not by itself coordinate two sessions and should not be run top-to-bottom as one script. Use it as a reference only; issue the statements in the separate connections as described above.

## Deadlock demonstration: required session choreography

Open separate USER1 and USER2 connections. Confirm both users can update the required rows, and ensure no unrelated transaction is holding them.

1. USER1 updates appointment 101 and leaves the transaction uncommitted.
2. USER2 updates doctor 1 and leaves the transaction uncommitted.
3. USER1 attempts to update doctor 1 (which USER2 has locked) and waits.
4. USER2 attempts to update appointment 101 (which USER1 has locked). Oracle should detect a deadlock and report ORA-00060.
5. After observing the result, explicitly ROLLBACK in both sessions to clean up remaining transaction work.

The supplied `15_deadlock.sql` lists four statements but does not label which connection should execute each one. The correct session assignment is described above. USER2 must reference `USER1.Doctors` when updating the owner schema's table. Review object privileges and the exact statements before demonstration.

## Checks before submission

- Verify `USER1.Doctors`, `USER1.Patients`, `USER1.Appointments` and `USER1.Appointments_LOG` exist.
- Verify USER2 can SELECT the required tables, INSERT/UPDATE Appointments, UPDATE Doctors, use the appointment sequence if required, and EXECUTE BOOK_APPOINTMENT.
- Verify each function's behavior with cancelled appointments and empty-result cases.
- Verify booking conflict tests use the exact same DATE and time and that cancelled appointments do not block a slot.
- Verify trigger logs are generated for both INSERT and UPDATE.
- Capture blocking and deadlock evidence from the separate sessions, including the observer output and ORA-00060 where applicable.
