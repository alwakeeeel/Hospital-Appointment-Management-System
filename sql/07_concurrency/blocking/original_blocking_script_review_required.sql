--Boody's code abdulrahman ya3ni

UPDATE Appointments
SET Status = 'COMPLETED'
WHERE AppointmentID = 101;

UPDATE USER1.Appointments
SET Status = 'SCHEDULED'
WHERE AppointmentID = 101;

SELECT USERNAME,
       SID,
       SERIAL#,
       EVENT,
       BLOCKING_SESSION
FROM V$SESSION
WHERE USERNAME IN ('USER1', 'USER2');

COMMIT;

COMMIT;