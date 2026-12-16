# Database design

## Entities

- **DOCTORS**: one row per doctor; primary key `DoctorID`.
- **PATIENTS**: one row per patient; primary key `PatientID`.
- **APPOINTMENTS**: one row per appointment; primary key `AppointmentID`; foreign keys `DoctorID` and `PatientID`.
- **APPOINTMENTS_LOG**: audit events for appointment inserts and updates; primary key `LogID`.

## Relationships

- One doctor can be referenced by many appointments (DOCTORS 1-to-many APPOINTMENTS).
- One patient can be referenced by many appointments (PATIENTS 1-to-many APPOINTMENTS).
- One appointment can generate multiple audit log rows over time (APPOINTMENTS 1-to-many APPOINTMENTS_LOG).

## ER diagram

```mermaid
erDiagram
    DOCTORS ||--o{ APPOINTMENTS : has
    PATIENTS ||--o{ APPOINTMENTS : books
    APPOINTMENTS ||--o{ APPOINTMENTS_LOG : generates
    DOCTORS {
        NUMBER DoctorID PK
        VARCHAR2 Name
        VARCHAR2 Specialty
        NUMBER ConsultationFee
    }
    PATIENTS {
        NUMBER PatientID PK
        VARCHAR2 Name
        VARCHAR2 Phone
    }
    APPOINTMENTS {
        NUMBER AppointmentID PK
        NUMBER DoctorID FK
        NUMBER PatientID FK
        DATE ApptDate
        NUMBER Fee
        VARCHAR2 Status
    }
    APPOINTMENTS_LOG {
        NUMBER LogID PK
        NUMBER AppointmentID
        VARCHAR2 ActionType
        TIMESTAMP ActionTime
    }
```

## Business rules represented in the submitted SQL

- Appointment status is restricted to `SCHEDULED`, `COMPLETED` or `CANCELLED`.
- Cancelled appointments are excluded by the submitted functions and aggregate views/queries.
- The booking procedure checks for an existing non-cancelled appointment for the same doctor/time and patient/time.
- Appointment `Fee` is copied from the doctor's `ConsultationFee` by the booking procedure.
- The audit trigger records `INSERT` and `UPDATE` actions.

Review the project specification with your instructor to confirm whether additional constraints (for example, unique active doctor/time and patient/time slots) are required at the database level.
