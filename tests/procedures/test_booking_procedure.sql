-- run as USER2 after the procedure, grants and sample appointments exist
-- run each test separately 

-- before testing
SELECT * FROM USER1.Appointments ORDER BY AppointmentID;

-- test 1: successful booking (fee = 500, status = SCHEDULED)

BEGIN
    USER1.BOOK_APPOINTMENT(1,1,TO_DATE('2026-12-20 10:00','YYYY-MM-DD HH24:MI'));
    COMMIT;
END;
/

SELECT * FROM USER1.Appointments
ORDER BY AppointmentID;
-- test 2: doctor conflict (expected ORA-20001)
BEGIN
    USER1.BOOK_APPOINTMENT(1,3,TO_DATE('2026-12-20 10:00','YYYY-MM-DD HH24:MI'));
    COMMIT;
END;
/

-- test 3: patient conflict (expected ORA-20002)
BEGIN
    USER1.BOOK_APPOINTMENT(4,6,TO_DATE('2026-12-13 14:00','YYYY-MM-DD HH24:MI'));
    COMMIT;
END;
/

-- test 4: cancelled appointment does not block a new booking
-- expected success, fee = 400, status = SCHEDULED
BEGIN
    USER1.BOOK_APPOINTMENT(5,5,TO_DATE('2026-12-12 12:00','YYYY-MM-DD HH24:MI'));
    COMMIT;
END;
/

SELECT * FROM USER1.Appointments
ORDER BY AppointmentID;