-- Boody's code tany aywa tany 


UPDATE Appointments
SET Status = 'COMPLETED'
WHERE AppointmentID = 101;

UPDATE USER1.Doctors
SET ConsultationFee = ConsultationFee + 1
WHERE DoctorID = 1;

UPDATE Doctors
SET ConsultationFee = ConsultationFee + 1
WHERE DoctorID = 1;

UPDATE USER1.Appointments
SET Status = 'SCHEDULED'
WHERE AppointmentID = 101;