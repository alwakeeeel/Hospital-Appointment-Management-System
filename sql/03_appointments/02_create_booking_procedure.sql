-- run as USER1 after tables, sequences and reference data are created

CREATE PROCEDURE BOOK_APPOINTMENT(p_doctor_id NUMBER,p_patient_id NUMBER,p_appt_date DATE)
AS
    doctor_count NUMBER;
    patient_count NUMBER;
    doctor_fee NUMBER;
BEGIN
    SELECT COUNT(*) INTO doctor_count
    FROM Appointments
    WHERE DoctorID = p_doctor_id
    AND ApptDate = p_appt_date
    AND Status != 'CANCELLED';

    IF doctor_count > 0 THEN
        RAISE_APPLICATION_ERROR(-20001,'Doctor already booked');
    END IF;

    SELECT COUNT(*) INTO patient_count
    FROM Appointments
    WHERE PatientID = p_patient_id
    AND ApptDate = p_appt_date
    AND Status != 'CANCELLED';

    IF patient_count > 0 THEN
        RAISE_APPLICATION_ERROR(-20002,'Patient already booked');
    END IF;

    SELECT ConsultationFee INTO doctor_fee
    FROM Doctors
    WHERE DoctorID = p_doctor_id;

    INSERT INTO Appointments
    VALUES (seq_appointments.NEXTVAL,p_doctor_id,p_patient_id, p_appt_date, doctor_fee, 'SCHEDULED');
END;
/


GRANT EXECUTE ON BOOK_APPOINTMENT TO USER2;
