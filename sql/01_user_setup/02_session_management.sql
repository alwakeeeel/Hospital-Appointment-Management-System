-- run as MANAGER_USER
alter user USER2 account lock;
alter user USER2 account unlock;

select USERNAME, SID, SERIAL# from V$SESSION
where SID = SYS_CONTEXT('USERENV', 'SID');