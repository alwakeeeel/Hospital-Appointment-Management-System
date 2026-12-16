-- PL/SQL Functions
CREATE OR REPLACE FUNCTION AVG_FEE_BY_SPECIALTY(
    p_specialty IN VARCHAR2
)
RETURN NUMBER
IS
    v_avg_fee NUMBER;
    
BEGIN
    SELECT NVL(AVG(a.Fee),0)
    INTO v_avg_fee
    FROM appointments a
    JOIN doctors d
        ON a.doctorid = d.doctorid
    WHERE d.Specialty = p_specialty
      AND a.Status <> 'CANCELLED';

    RETURN v_avg_fee;
END;
/    

CREATE OR REPLACE FUNCTION TOTAL_PATIENT_FEES(
    p_patient_id IN NUMBER
)
RETURN NUMBER
IS
    v_total_fees NUMBER;
BEGIN
    SELECT NVL(SUM(Fee), 0)
    INTO v_total_fees
    FROM Appointments
    WHERE PatientID = p_patient_id
      AND Status <> 'CANCELLED';

    RETURN v_total_fees;
END;
/

CREATE OR REPLACE FUNCTION MOST_BOOKED_DOCTOR
RETURN VARCHAR2
IS
    v_doctor_name VARCHAR2(100);
BEGIN
    SELECT Name
    INTO v_doctor_name
    FROM (
        SELECT
            d.Name,
            d.DoctorID,
            COUNT(a.AppointmentID) AS appointment_count
        FROM Doctors d
        LEFT JOIN Appointments a
            ON d.DoctorID = a.DoctorID
            AND a.Status <> 'CANCELLED'
        GROUP BY d.Name, d.DoctorID
        ORDER BY appointment_count DESC, d.DoctorID ASC
    )
    WHERE ROWNUM = 1;

    RETURN v_doctor_name;
END;
/