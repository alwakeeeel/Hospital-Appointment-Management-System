-- =====================================================================
-- 12_join_query.sql  |  Member 5  |  Part g: additional SQL query
-- Run as: USER1
-- Joins Doctors with Appointments, groups by doctor, shows appointment
-- count and total fees, ordered by total fees (highest first).
-- Assumption (documented): CANCELLED appointments are excluded from the
-- count and fee total, consistent with the three functions. The condition
-- is in the ON clause of a LEFT JOIN so doctors with no active
-- appointments still appear with 0.
-- =====================================================================
SET LINESIZE 200
COLUMN DoctorName FORMAT A25

SELECT d.DoctorID,
       d.Name                  AS DoctorName,
       COUNT(a.AppointmentID)  AS AppointmentCount,
       NVL(SUM(a.Fee), 0)      AS TotalFees
FROM   Doctors d
LEFT   JOIN Appointments a
       ON  a.DoctorID = d.DoctorID
       AND a.Status  <> 'CANCELLED'
GROUP  BY d.DoctorID, d.Name
ORDER  BY TotalFees DESC, d.DoctorID;
