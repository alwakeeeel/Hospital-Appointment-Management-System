-- run as admin
create role MANAGER_ROLE;
create user MANAGER_USER identified by manager_123;

grant create session, create user, alter user, grant any privilege to MANAGER_ROLE;
grant select on sys.v_$session to MANAGER_ROLE;
grant MANAGER_ROLE to MANAGER_USER;

-- run as MANAGER_USER
create user USER1 identified by user1_123
    default tablespace users
    quota unlimited on users;

create user USER2 identified by user2_123
    default tablespace users
    quota unlimited on users;

grant create session to USER1 with admin option;
grant create table, create sequence, create view, create procedure, create trigger to USER1;

-- run as USER1
grant create session to USER2;