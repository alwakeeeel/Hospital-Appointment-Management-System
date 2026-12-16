-- =====================================================================
-- 13_views.sql  |  Member 5  |  Part h: views
-- Run as: USER1 (after tables + data exist)
-- =====================================================================

-- View 1: appointment details (ALL statuses, so cancelled rows stay visible)
CREATE OR REPLACE VIEW V_Appointments_DETAILS AS
SELECT a.AppointmentID,
       d.Name       AS DoctorName,
       d.Specialty  AS Specialty,
       p.Name       AS PatientName,
       p.Phone      AS PatientPhone,
       a.ApptDate,
       a.Fee,
       a.Status
FROM   Appointments a
JOIN   Doctors  d ON d.DoctorID  = a.DoctorID
JOIN   Patients p ON p.PatientID = a.PatientID;

-- View 2: count and total fee per specialty
-- Assumption (documented): CANCELLED appointments are excluded.
CREATE OR REPLACE VIEW V_Appointments_SUMMARY AS
SELECT d.Specialty,
       COUNT(a.AppointmentID) AS AppointmentCount,
       NVL(SUM(a.Fee), 0)     AS TotalFee
FROM   Doctors d
LEFT   JOIN Appointments a
       ON  a.DoctorID = d.DoctorID
       AND a.Status  <> 'CANCELLED'
GROUP  BY d.Specialty;

-- Capture these outputs for the screenshots
SET LINESIZE 200
COLUMN DoctorName   FORMAT A22
COLUMN PatientName  FORMAT A18
COLUMN Specialty    FORMAT A14
COLUMN PatientPhone FORMAT A13

SELECT * FROM V_Appointments_DETAILS ORDER BY AppointmentID;
SELECT * FROM V_Appointments_SUMMARY ORDER BY Specialty;
