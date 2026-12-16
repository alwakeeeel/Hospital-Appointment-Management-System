-- Run as USER1
grant select on Doctors to USER2 with grant option;
grant select on Patients to USER2;
grant select on Appointments to USER2;
grant select on Appointments_LOG to USER2;

grant insert, update on Appointments to USER2;
grant update on Doctors to USER2;
grant select on seq_appointments to USER2;
grant execute on BOOK_APPOINTMENT to USER2;