-- ============================================================
-- DATABASE PROGRAMMING ASSIGNMENT 2
-- Oracle Pluggable Database Administration
-- ============================================================
-- Student Name       : MBARUSHIMANA Ezechiel
-- Registration No.   : 26255_2024
-- Department         : Software Engineering
-- Database           : Oracle Database 21c Express Edition
-- Tool Used          : Oracle SQL Developer
-- ============================================================
-- IMPORTANT:
-- This script is prepared for GitHub submission.
-- Do not upload your real Oracle password to a public GitHub repository.
-- If you want to run this script locally, replace ChangeThisPassword123
-- with your local password before running.
-- ============================================================

DEFINE local_password = ChangeThisPassword123;

-- ============================================================
-- PART 1: CONNECT AS SYS / SYSTEM IN ROOT CONTAINER
-- Run this section in the root container CDB$ROOT.
-- ============================================================

SELECT SYS_CONTEXT('USERENV','CON_NAME') AS current_container,
USER AS current_user
FROM dual;

SHOW PDBS;

-- ============================================================
-- PART 2: CHECK SEED FILES AND DATABASE FILE PATHS
-- ============================================================

SELECT file_name
FROM cdb_data_files
WHERE con_id = 2;

SELECT con_id, name
FROM v$datafile
ORDER BY con_id, name;

-- ============================================================
-- PART 3: CREATE PERSONAL PLUGGABLE DATABASE
-- PDB Name: EZ_PDB_26255_2024
-- Admin User: ezechiel_admin
-- ============================================================

CREATE PLUGGABLE DATABASE ez_pdb_26255_2024
ADMIN USER ezechiel_admin IDENTIFIED BY &local_password
ROLES = (DBA)
FILE_NAME_CONVERT = (
'C:\APP\LENOVO\PRODUCT\21C\ORADATA\XE\PDBSEED',
'C:\APP\LENOVO\PRODUCT\21C\ORADATA\XE\EZ_PDB_26255_2024'
);

ALTER PLUGGABLE DATABASE ez_pdb_26255_2024 OPEN;

ALTER PLUGGABLE DATABASE ez_pdb_26255_2024 SAVE STATE;

SHOW PDBS;

-- ============================================================
-- PART 4: VERIFY PERSONAL PDB CONNECTION
-- Run this section after connecting to EZ_PDB_26255_2024.
-- ============================================================

SELECT SYS_CONTEXT('USERENV','CON_NAME') AS current_container,
USER AS current_user
FROM dual;

-- ============================================================
-- PART 5: CREATE ASSIGNMENT USER INSIDE PERSONAL PDB
-- User: ezechiel_plsqlauca_26255_2024
-- ============================================================

CREATE USER ezechiel_plsqlauca_26255_2024
IDENTIFIED BY &local_password;

GRANT CREATE SESSION, CREATE TABLE, CREATE VIEW, CREATE SEQUENCE, CREATE PROCEDURE
TO ezechiel_plsqlauca_26255_2024;

-- ============================================================
-- PART 6: CREATE DEDICATED TABLESPACE FOR ASSIGNMENT USER
-- This was needed because the USERS tablespace was not available.
-- ============================================================

CREATE TABLESPACE ez_assignment_data
DATAFILE 'C:\APP\LENOVO\PRODUCT\21C\ORADATA\XE\EZ_PDB_26255_2024\ez_assignment_data01.dbf'
SIZE 100M
AUTOEXTEND ON
NEXT 10M
MAXSIZE 500M;

ALTER USER ezechiel_plsqlauca_26255_2024
DEFAULT TABLESPACE ez_assignment_data;

ALTER USER ezechiel_plsqlauca_26255_2024
QUOTA UNLIMITED ON ez_assignment_data;

-- ============================================================
-- PART 7: VERIFY ASSIGNMENT USER LOGIN
-- Run this after connecting as ezechiel_plsqlauca_26255_2024.
-- ============================================================

SELECT SYS_CONTEXT('USERENV','CON_NAME') AS current_container,
USER AS current_user
FROM dual;

SELECT SYS_CONTEXT('USERENV','CON_NAME') || ' | ' || USER AS login_proof
FROM dual;

-- ============================================================
-- PART 8: TEMPORARY PDB CREATION
-- Run this section in CDB$ROOT using SYS_ROOT_XE.
-- ============================================================

CREATE PLUGGABLE DATABASE temp_pdb_26255_2024
ADMIN USER temp_admin IDENTIFIED BY &local_password
ROLES = (DBA)
FILE_NAME_CONVERT = (
'C:\APP\LENOVO\PRODUCT\21C\ORADATA\XE\PDBSEED',
'C:\APP\LENOVO\PRODUCT\21C\ORADATA\XE\TEMP_PDB_26255_2024'
);

ALTER PLUGGABLE DATABASE temp_pdb_26255_2024 OPEN;

SHOW PDBS;

-- ============================================================
-- PART 9: TEMPORARY PDB DELETION
-- Run this section in CDB$ROOT using SYS_ROOT_XE.
-- ============================================================

ALTER PLUGGABLE DATABASE temp_pdb_26255_2024 CLOSE IMMEDIATE;

DROP PLUGGABLE DATABASE temp_pdb_26255_2024 INCLUDING DATAFILES;

SHOW PDBS;

-- ============================================================
-- PART 10: ENABLE ORACLE ENTERPRISE MANAGER DATABASE EXPRESS
-- Run this section in CDB$ROOT.
-- ============================================================

SELECT DBMS_XDB_CONFIG.GETHTTPSPORT() AS https_port
FROM dual;

EXEC DBMS_XDB_CONFIG.SETHTTPSPORT(5500);

SELECT DBMS_XDB_CONFIG.GETHTTPSPORT() AS https_port
FROM dual;

-- OEM URL:
-- https://localhost:5500/em

-- ============================================================
-- PART 11: FINAL VERIFICATION
-- ============================================================

SHOW PDBS;

SELECT SYS_CONTEXT('USERENV','CON_NAME') AS current_container,
USER AS current_user
FROM dual;

-- ============================================================
-- END OF SCRIPT
-- ============================================================

