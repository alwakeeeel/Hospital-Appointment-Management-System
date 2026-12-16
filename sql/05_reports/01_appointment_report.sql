-- =====================================================================
-- 11_report.sql  |  Member 5  |  Part f: PL/SQL report
-- Run as: USER1
-- Cursor FOR LOOP over ONE joined query (Doctors + Patients + Appointments).
-- Every appointment is printed, INCLUDING CANCELLED ones, with a status label.
-- =====================================================================
SET SERVEROUTPUT ON SIZE UNLIMITED
SET LINESIZE 200

DECLARE
    v_label VARCHAR2(30);
    v_count NUMBER := 0;
BEGIN
    DBMS_OUTPUT.PUT_LINE('=== HOSPITAL APPOINTMENTS REPORT ===');
    DBMS_OUTPUT.PUT_LINE(RPAD('-', 120, '-'));

    FOR rec IN (
        SELECT a.AppointmentID,
               d.Name      AS DoctorName,
               d.Specialty AS Specialty,
               p.Name      AS PatientName,
               a.ApptDate  AS ApptDate,
               a.Fee       AS Fee,
               a.Status    AS Status
        FROM   Appointments a
        JOIN   Doctors  d ON d.DoctorID  = a.DoctorID
        JOIN   Patients p ON p.PatientID = a.PatientID
        ORDER  BY a.ApptDate, a.AppointmentID
    ) LOOP
        IF rec.Status = 'SCHEDULED' THEN
            v_label := 'Upcoming appointment';
        ELSIF rec.Status = 'COMPLETED' THEN
            v_label := 'Completed appointment';
        ELSIF rec.Status = 'CANCELLED' THEN
            v_label := 'Cancelled appointment';
        ELSE
            v_label := 'Unknown status';
        END IF;

        v_count := v_count + 1;

        DBMS_OUTPUT.PUT_LINE(
            'Appt #'      || rec.AppointmentID ||
            ' | Doctor: '  || rec.DoctorName ||
            ' | Specialty: ' || rec.Specialty ||
            ' | Patient: ' || rec.PatientName ||
            ' | Date: '    || TO_CHAR(rec.ApptDate, 'YYYY-MM-DD HH24:MI') ||
            ' | Fee: '     || TO_CHAR(rec.Fee, 'FM999990.00') ||
            ' | Status: '  || rec.Status ||
            ' -> '         || v_label);
    END LOOP;

    DBMS_OUTPUT.PUT_LINE(RPAD('-', 120, '-'));
    DBMS_OUTPUT.PUT_LINE('Total appointments listed: ' || v_count);
END;
/
