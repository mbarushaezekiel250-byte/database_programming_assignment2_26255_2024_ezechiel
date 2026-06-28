# Database Programming Assignment 2

## Oracle Pluggable Database Administration

### Student Information

**Student Name:** MBARUSHIMANA Ezechiel
**Registration Number:** 26255_2024
**Department:** Software Engineering
**Course:** Database Programming
**Institution:** UNILAK
**Tool Used:** Oracle SQL Developer
**Database:** Oracle Database 21c Express Edition

---

## Project Description

This project demonstrates Oracle Pluggable Database administration using Oracle Database 21c Express Edition and Oracle SQL Developer. The assignment includes creating and managing pluggable databases, creating users, assigning privileges, configuring tablespaces, testing database connections, enabling Oracle Enterprise Manager Database Express, and documenting all steps with screenshots.

---

## Assignment Objectives

The main objectives of this assignment were to:

1. Connect to Oracle Database using SQL Developer.
2. Verify the root container and existing pluggable databases.
3. Create a personal pluggable database.
4. Open the created pluggable database in read/write mode.
5. Save the state of the pluggable database.
6. Create an administrative user inside the personal PDB.
7. Create an assignment user with required privileges.
8. Create a dedicated tablespace for the assignment user.
9. Verify successful login of the assignment user.
10. Create a temporary pluggable database.
11. Open and verify the temporary PDB.
12. Drop the temporary PDB including its datafiles.
13. Enable Oracle Enterprise Manager Database Express.
14. Access the Oracle Enterprise Manager dashboard.
15. Capture screenshots as evidence of each important step.

---

## Folder Structure

```text
database_programming_assignment2_26255_2024_ezechiel
│
├── sql
│   └── assignment2_oracle_pdb_administration.sql
│
├── screenshots
│   ├── 01_system_connection_success.png
│   ├── 02_seed_file_query_no_result.png
│   ├── 03_seed_datafile_paths.png
│   ├── 04_personal_pdb_created.png
│   ├── 05_personal_pdb_opened.png
│   ├── 08_personal_pdb_save_state_confirmed.png
│   ├── 09_admin_connection_to_personal_pdb_success.png
│   ├── 10_assignment_user_created_quota_error.png
│   ├── 13_pdb_reopened_read_write.png
│   ├── 14_assignment_user_login_success.png
│   ├── 15_temporary_pdb_created.png
│   ├── 16_temporary_pdb_opened_read_write.png
│   ├── 17_temporary_pdb_deleted.png
│   ├── 18_oem_port_5500_enabled.png
│   └── 19_oem_dashboard_login_success.png
│
├── report
│   └── Database_Programming_Assignment2_Report_MB_Ezechiel.docx
│
└── README.md
```

---

## SQL Script

The SQL script is located in the `sql` folder:

```text
sql/assignment2_oracle_pdb_administration.sql
```

The script contains commands for:

* Checking current Oracle container
* Displaying pluggable databases
* Checking database file paths
* Creating a personal PDB
* Opening and saving the PDB state
* Creating users and granting privileges
* Creating a dedicated tablespace
* Creating and deleting a temporary PDB
* Enabling Oracle Enterprise Manager Database Express
* Performing final verification queries

---

## Screenshots

The `screenshots` folder contains evidence for each major step performed during the assignment. These screenshots show successful execution of SQL commands, created databases, user login verification, temporary PDB management, and Oracle Enterprise Manager access.

---

## Oracle Enterprise Manager

Oracle Enterprise Manager Database Express was enabled using port `5500`.

The dashboard was accessed using:

```text
https://localhost:5500/em
```

A screenshot of the dashboard is included in the screenshots folder.

---

## Conclusion

This assignment helped me understand how to administer Oracle Pluggable Databases using Oracle SQL Developer. I learned how to create, open, save, and delete PDBs, manage users and privileges, configure tablespaces, and verify database operations using SQL queries and Oracle Enterprise Manager Database Express.
