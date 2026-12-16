CREATE OR REPLACE TRIGGER trg_appointments_audit
AFTER INSERT OR UPDATE ON Appointments
FOR EACH ROW
BEGIN
    IF INSERTING THEN
        INSERT INTO Appointments_LOG (LogID, AppointmentID, ActionType, ActionTime)
        VALUES (seq_appt_log.NEXTVAL, :NEW.AppointmentID, 'INSERT', SYSTIMESTAMP);
    ELSIF UPDATING THEN
        INSERT INTO Appointments_LOG (LogID, AppointmentID, ActionType, ActionTime)
        VALUES (seq_appt_log.NEXTVAL, :NEW.AppointmentID, 'UPDATE', SYSTIMESTAMP);
    END IF;
END;

INSERT INTO Appointments (AppointmentID, DoctorID, PatientID, ApptDate, Fee, Status)
VALUES (seq_appointments.NEXTVAL, 1, 1, TO_DATE('2026-12-10 10:00', 'YYYY-MM-DD HH24:MI'), 500.00, 'SCHEDULED');

UPDATE Appointments
SET Status = 'COMPLETED'
WHERE DoctorID = 1 AND PatientID = 1 AND ApptDate = TO_DATE('2026-12-10 10:00', 'YYYY-MM-DD HH24:MI');

COMMIT;

SELECT * FROM Appointments_LOG ORDER BY LogID;