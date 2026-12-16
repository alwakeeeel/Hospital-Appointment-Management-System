-- run as USER2
insert into USER1.Appointments (AppointmentID, DoctorID, PatientID, ApptDate, Fee, Status)
values (USER1.seq_appointments.nextval, 1, 2, to_date('2026-12-11 09:00', 'YYYY-MM-DD HH24:MI'), 500.00, 'COMPLETED');

insert into USER1.Appointments (AppointmentID, DoctorID, PatientID, ApptDate, Fee, Status)
values (USER1.seq_appointments.nextval, 2, 3, to_date('2026-12-11 10:00', 'YYYY-MM-DD HH24:MI'), 600.00, 'SCHEDULED');

insert into USER1.Appointments (AppointmentID, DoctorID, PatientID, ApptDate, Fee, Status)
values (USER1.seq_appointments.nextval, 3, 4, to_date('2026-12-12 11:00', 'YYYY-MM-DD HH24:MI'), 300.00, 'COMPLETED');

insert into USER1.Appointments (AppointmentID, DoctorID, PatientID, ApptDate, Fee, Status)
values (USER1.seq_appointments.nextval, 5, 5, to_date('2026-12-12 12:00', 'YYYY-MM-DD HH24:MI'), 400.00, 'CANCELLED');

insert into USER1.Appointments (AppointmentID, DoctorID, PatientID, ApptDate, Fee, Status)
values (USER1.seq_appointments.nextval, 1, 6, to_date('2026-12-13 14:00', 'YYYY-MM-DD HH24:MI'), 500.00, 'SCHEDULED');

commit;

select * from USER1.Appointments order by AppointmentID;
select * from USER1.Appointments_LOG order by LogID;