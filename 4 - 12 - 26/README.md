# CityCare Hospital Database – MySQL Practical

## 1. Practical Overview

**Date:** 04 December 2026  
**Student:** Albin Reji  
**Register Number:** 26PMC161  
**Database:** `citycare_db`

### Aim

To create a hospital database using MySQL and understand how SQL constraints maintain data accuracy and consistency.

### Problem Statement

A hospital needs to maintain information about its departments, doctors, patients, and appointments. Without proper database rules, duplicate information, invalid values, and incorrect relationships may be stored.

### Solution

We create a relational database with four tables and apply SQL constraints to prevent invalid data.

## 2. Database and Table Creation

### Database

```sql
CREATE DATABASE citycare_db;
USE citycare_db;
```

**Explanation:** Creates the hospital database and selects it for further operations.

**Expected Result:** The database is created and selected successfully.

### Tables

| Table | Purpose |
|---|---|
| department | Stores department information |
| doctor | Stores doctor information |
| patient | Stores patient information |
| appointment | Stores appointment information |

**Screenshot – Database and Tables**

<img width="1351" height="658" alt="Screenshot 2026-12-14 100357" src="https://github.com/user-attachments/assets/d3156f04-fe67-4c25-868e-09cfddd4756c" />

<img width="1356" height="666" alt="Screenshot 2026-12-14 094837" src="https://github.com/user-attachments/assets/56e7a33c-c2f6-4e46-af25-48d25ada5117" />

<img width="1507" height="960" alt="Screenshot 2026-12-14 094907" src="https://github.com/user-attachments/assets/53d1e090-7ceb-46fa-ae25-eb851ee2862e" />

<img width="1576" height="953" alt="Screenshot 2026-12-14 094925" src="https://github.com/user-attachments/assets/329dbbe6-9e85-4522-8ec3-29da84978e79" />

<img width="1582" height="947" alt="Screenshot 2026-12-14 094938" src="https://github.com/user-attachments/assets/c4e25f9a-63a8-42e9-9b7f-bc90203858d5" />

## 3. SQL Constraints Used

### 3.1 PRIMARY KEY

**Problem:** Two records should not have the same primary ID.

**Solution:** PRIMARY KEY uniquely identifies each record.

**Expected Result:** Duplicate primary key values are rejected.

### 3.2 AUTO_INCREMENT

**Purpose:** Automatically generates a new ID when a record is inserted.

**Expected Result:** MySQL generates the next available ID.

### 3.3 NOT NULL

**Problem:** Important information should not be left empty.

**Solution:** NOT NULL prevents inserting NULL into a required column.

**Expected Result:** MySQL rejects the insertion when a required value is missing.

### 3.4 UNIQUE

**Problem:** Duplicate phone numbers should not be accepted where uniqueness is required.

**Solution:** UNIQUE prevents duplicate values in the specified column.

**Expected Result:** MySQL returns duplicate-entry error 1062.

### 3.5 FOREIGN KEY

**Problem:** A doctor should not be assigned to a department that does not exist.

**Solution:** FOREIGN KEY connects related tables and checks whether the referenced record exists.

**Expected Result:** MySQL rejects an invalid reference with error 1452.

### 3.6 CHECK

**Problem:** Invalid values, such as an unsupported blood group, should not be accepted.

**Solution:** CHECK validates data against a specified condition.

**Expected Result:** MySQL returns check constraint error 3819 when the condition is violated.

### 3.7 DEFAULT

**Purpose:** Automatically assigns a predefined value when an optional column is not provided.

**Expected Result:** MySQL inserts the default value.

## 4. Inserting Sample Records

Insert sample records into the department, doctor, patient, and appointment tables.

**Explanation:** INSERT INTO is used to add new records to a table.

**Expected Result:** The records are stored successfully if all constraints are satisfied.

**Screenshot – Inserted Records**

<img width="1406" height="961" alt="Screenshot 2026-12-14 095010" src="https://github.com/user-attachments/assets/c1cdb1ee-7e8d-4b0b-82f0-3de89c879b67" />

<img width="1595" height="946" alt="Screenshot 2026-12-14 095026" src="https://github.com/user-attachments/assets/a101f831-6def-47f9-a1ed-295aa98bd171" />

<img width="1480" height="953" alt="Screenshot 2026-12-14 095043" src="https://github.com/user-attachments/assets/5d9d3701-bc1b-420a-b681-9e49bb061fea" />

<img width="1566" height="918" alt="Screenshot 2026-12-14 095111" src="https://github.com/user-attachments/assets/a524c942-d50f-45e5-9acd-e8875fdc3537" />

## 5. Constraint Testing and Error Handling

This section demonstrates how the database handles invalid data.

| Test | Problem | Expected MySQL result |
|---|---|---|
| Foreign key test | Referencing a non-existing department ID | Error 1452 |
| CHECK test | Inserting an invalid blood group | Error 3819 |
| UNIQUE test | Inserting a duplicate phone number | Error 1062 |
| NOT NULL test | Leaving a required column empty | NOT NULL constraint error |

### Why did these errors occur?

These errors are not database failures. They show that the constraints are working and preventing invalid records from being inserted.

## 6. Verifying the Database

```sql
SHOW TABLES;

SELECT * FROM department;
SELECT * FROM doctor;
SELECT * FROM patient;
SELECT * FROM appointment;
```

**Explanation:** SELECT retrieves records from the tables. SHOW TABLES displays the tables available in the selected database.

**Expected Result:** The database tables and their stored records are displayed.


## 7. What We Learned

- How to create a database and tables in MySQL.
- How to establish relationships between tables.
- How to use PRIMARY KEY and FOREIGN KEY.
- How to apply NOT NULL, UNIQUE, CHECK, DEFAULT, and AUTO_INCREMENT.
- How to test database constraints.
- How to identify and understand MySQL error messages.
- How constraints help maintain data integrity.

## 8. Conclusion

The CityCare Hospital Database practical demonstrates how MySQL can be used to create and manage a relational database. By applying SQL constraints and testing invalid records, we understand how a database prevents duplicate, incomplete, and inconsistent information.

**Technology Used:** MySQL  
**Practical:** CityCare Hospital Database  
**Prepared by:** Albin Reji 
**Register Number:** 26PMC161
