INSERT INTO Doctors (DoctorID, Name, Specialty, ConsultationFee)
VALUES (seq_doctors.NEXTVAL, 'Dr. Ahmed Ali', 'Cardiology', 500.00);

INSERT INTO Doctors (DoctorID, Name, Specialty, ConsultationFee)
VALUES (seq_doctors.NEXTVAL, 'Dr. Marium Sayed', 'Cardiology', 600.00);

INSERT INTO Doctors (DoctorID, Name, Specialty, ConsultationFee)
VALUES (seq_doctors.NEXTVAL, 'Dr. Ayman Mohamed', 'Pediatrics', 300.00);

INSERT INTO Doctors (DoctorID, Name, Specialty, ConsultationFee)
VALUES (seq_doctors.NEXTVAL, 'Dr. Mona Ibrahim', 'Pediatrics', 350.00);

INSERT INTO Doctors (DoctorID, Name, Specialty, ConsultationFee)
VALUES (seq_doctors.NEXTVAL, 'Dr. Ahmed Nabil', 'Dermatology', 400.00);

INSERT INTO Doctors (DoctorID, Name, Specialty, ConsultationFee)
VALUES (seq_doctors.NEXTVAL, 'Dr. Alaa Adel', 'Orthopedics', 450.00);

INSERT INTO Patients (PatientID, Name, Phone)
VALUES (seq_patients.NEXTVAL, 'Youssef Ibrahim', '01011112222');

INSERT INTO Patients (PatientID, Name, Phone)
VALUES (seq_patients.NEXTVAL, 'Mariam Mahmoud', '01122223333');

INSERT INTO Patients (PatientID, Name, Phone)
VALUES (seq_patients.NEXTVAL, 'Ali Hassan', '01233334444');

INSERT INTO Patients (PatientID, Name, Phone)
VALUES (seq_patients.NEXTVAL, 'Salma Mostafa', '01544445555');

INSERT INTO Patients (PatientID, Name, Phone)
VALUES (seq_patients.NEXTVAL, 'Kareem Adel', '01099998888');

INSERT INTO Patients (PatientID, Name, Phone)
VALUES (seq_patients.NEXTVAL, 'Hana Sherif', '01188887777');

COMMIT;

SELECT * FROM Doctors ORDER BY DoctorID;
SELECT * FROM Patients ORDER BY PatientID
SELECT * FROM Doctors ORDER BY DoctorID;;