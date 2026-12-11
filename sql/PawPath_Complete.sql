/* ===================================================================
   PawPath - Pet Adoption Management System
   =================================================================== */

/* ===================================================================
   STUDENT 1 : Shelters & Employees
   =================================================================== */

-- Database
CREATE DATABASE IF NOT EXISTS PawPath
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE PawPath;


-- Drop old tables
DROP TABLE IF EXISTS Employees;
DROP TABLE IF EXISTS Shelters;


-- Tables
CREATE TABLE Shelters (
    shelter_id    INT AUTO_INCREMENT,
    shelter_name  VARCHAR(100) NOT NULL,
    city          VARCHAR(50)  NOT NULL,
    address       VARCHAR(200),
    phone         VARCHAR(15)  NOT NULL,
    email         VARCHAR(100),
    capacity      INT          NOT NULL,
    opening_date  DATE,
    CONSTRAINT pk_shelters       PRIMARY KEY (shelter_id),
    CONSTRAINT uq_shelter_name   UNIQUE (shelter_name),
    CONSTRAINT chk_shelter_cap   CHECK (capacity > 0)
) ENGINE=InnoDB;

CREATE TABLE Employees (
    employee_id   INT AUTO_INCREMENT,
    shelter_id    INT          NOT NULL,
    first_name    VARCHAR(50)  NOT NULL,
    last_name     VARCHAR(50)  NOT NULL,
    job_title     VARCHAR(50)  NOT NULL,
    phone         VARCHAR(15),
    email         VARCHAR(100),
    hire_date     DATE         NOT NULL,
    salary        DECIMAL(8,2),
    CONSTRAINT pk_employees      PRIMARY KEY (employee_id),
    CONSTRAINT uq_employee_email UNIQUE (email),
    CONSTRAINT chk_salary        CHECK (salary IS NULL OR salary >= 0),
    CONSTRAINT fk_emp_shelter    FOREIGN KEY (shelter_id)
        REFERENCES Shelters (shelter_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;


-- Sample data
INSERT INTO Shelters (shelter_name, city, address, phone, email, capacity, opening_date) VALUES
('PawPath Riyadh Center',  'Riyadh', 'Al Olaya District',   '0112345678', 'riyadh@pawpath.sa',  80, '2018-03-15'),
('PawPath Jeddah Center',  'Jeddah', 'Al Rawdah District',  '0126543210', 'jeddah@pawpath.sa',  60, '2019-07-01'),
('PawPath Dammam Center',  'Dammam', 'Al Faisaliyah',       '0138765432', 'dammam@pawpath.sa',  45, '2020-11-20'),
('PawPath Abha Center',    'Abha',   'Al Manhal District',  '0172233445', 'abha@pawpath.sa',    30, '2021-05-10'),
('PawPath Qassim Center',  'Buraydah','Al Iskan District',  '0163344556', 'qassim@pawpath.sa',  35, '2022-02-05');

INSERT INTO Employees (shelter_id, first_name, last_name, job_title, phone, email, hire_date, salary) VALUES
(1, 'Sara',   'Alharbi',   'Shelter Manager',    '0501111111', 'sara.alharbi@pawpath.sa',   '2018-04-01', 12000.00),
(1, 'Noura',  'Alotaibi',  'Veterinarian',       '0502222222', 'noura.alotaibi@pawpath.sa', '2018-06-15', 14000.00),
(1, 'Khalid', 'Alqahtani', 'Animal Caretaker',   '0503333333', 'khalid.alqahtani@pawpath.sa','2019-01-10', 5500.00),
(2, 'Reem',   'Alzahrani', 'Shelter Manager',    '0504444444', 'reem.alzahrani@pawpath.sa', '2019-07-15', 11500.00),
(2, 'Fahad',  'Alghamdi',  'Adoption Coordinator','0505555555','fahad.alghamdi@pawpath.sa', '2020-02-01', 7000.00),
(3, 'Lama',   'Aldosari',  'Veterinarian',       '0506666666', 'lama.aldosari@pawpath.sa',  '2020-12-01', 13500.00),
(3, 'Omar',   'Alshehri',  'Animal Caretaker',   '0507777777', 'omar.alshehri@pawpath.sa',  '2021-03-20', 5000.00),
(4, 'Hind',   'Alasiri',   'Shelter Manager',    '0508888888', 'hind.alasiri@pawpath.sa',   '2021-06-01', 11000.00),
(5, 'Majed',  'Almutairi', 'Adoption Coordinator','0509999999','majed.almutairi@pawpath.sa','2022-03-01', 6800.00);


/* ===================================================================
   STUDENT 2 : Animal_Types & Animals
   =================================================================== */
USE PawPath;


-- Tables
CREATE TABLE Animal_Types (
    type_id   INT AUTO_INCREMENT,
    type_name VARCHAR(50) NOT NULL,

    CONSTRAINT pk_animal_types PRIMARY KEY (type_id),
    CONSTRAINT uq_type_name UNIQUE (type_name)
) ENGINE=InnoDB;

CREATE TABLE Animals (
    animal_id       INT AUTO_INCREMENT,
    animal_name     VARCHAR(60) NOT NULL,
    type_id         INT NOT NULL,
    shelter_id      INT NOT NULL,
    adoption_status VARCHAR(20) NOT NULL DEFAULT 'Available',
    CONSTRAINT pk_animals PRIMARY KEY (animal_id),
    CONSTRAINT fk_animals_type FOREIGN KEY (type_id)
        REFERENCES Animal_Types (type_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_animals_shelter FOREIGN KEY (shelter_id)
        REFERENCES Shelters (shelter_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;


-- Sample data
INSERT INTO Animal_Types (type_id, type_name)
VALUES
    (1, 'Cat'),
    (2, 'Dog'),
    (3, 'Rabbit'),
    (4, 'Bird');

INSERT INTO Animals (animal_name, type_id, shelter_id)
VALUES
    ('Luna',   1, 1),
    ('Max',    2, 1),
    ('Milo',   1, 2),
    ('Coco',   4, 2),
    ('Rocky',  2, 3),
    ('Daisy',  3, 3),
    ('Bella',  1, 4),
    ('Peanut', 3, 4),
    ('Buddy',  2, 5),
    ('Kiwi',   4, 5);

/* ===================================================================
   STUDENT 3 : Adopters & Adoption_Applications
   =================================================================== */

USE PawPath;


/* Tables */

CREATE TABLE Adopters (
    adopter_id INT AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    phone VARCHAR(15) NOT NULL,
    email VARCHAR(100),
    city VARCHAR(50) NOT NULL,
    address VARCHAR(200),
    registration_date DATE NOT NULL,

    CONSTRAINT pk_adopters PRIMARY KEY (adopter_id),
    CONSTRAINT uq_adopter_phone UNIQUE (phone),
    CONSTRAINT uq_adopter_email UNIQUE (email)
) ENGINE=InnoDB;


CREATE TABLE Adoption_Applications (
    application_id INT AUTO_INCREMENT,
    adopter_id INT NOT NULL,
    animal_id INT NOT NULL,
    reviewed_by INT NULL,
    application_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Pending',
    review_date DATE NULL,

    CONSTRAINT pk_applications PRIMARY KEY (application_id),
    CONSTRAINT uq_adopter_animal UNIQUE (adopter_id, animal_id),

    CONSTRAINT chk_app_status
        CHECK (status IN ('Pending', 'Approved', 'Rejected', 'Cancelled')),

    CONSTRAINT chk_review_date
        CHECK (review_date IS NULL OR review_date >= application_date),

    CONSTRAINT fk_app_adopter FOREIGN KEY (adopter_id)
        REFERENCES Adopters (adopter_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT fk_app_animal FOREIGN KEY (animal_id)
        REFERENCES Animals (animal_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT fk_app_employee FOREIGN KEY (reviewed_by)
        REFERENCES Employees (employee_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL
) ENGINE=InnoDB;


/* Sample Data */

INSERT INTO Adopters
(first_name, last_name, phone, email, city, address, registration_date)
VALUES
('Abdullah', 'Alharthi', '0551000001', 'abdullah@email.com',
 'Riyadh', 'Al Malqa', '2026-08-20'),

('Maha', 'Alsubaie', '0551000002', 'maha@email.com',
 'Jeddah', 'Al Rawdah', '2026-08-25'),

('Turki', 'Alanazi', '0551000003', 'turki@email.com',
 'Dammam', 'Al Shati', '2026-09-01'),

('Ghada', 'Almalki', '0551000004', 'ghada@email.com',
 'Abha', 'Al Mansak', '2026-09-03');


INSERT INTO Adoption_Applications
(adopter_id, animal_id, reviewed_by, application_date, status, review_date)
VALUES
(1, 1, 1, '2026-09-02', 'Approved', '2026-09-06'),
(2, 2, 5, '2026-09-03', 'Rejected', '2026-09-06'),
(3, 5, NULL, '2026-10-11', 'Pending', NULL),
(4, 5, NULL, '2026-10-20', 'Pending', NULL);


/* Tests: SELECT, JOIN, GROUP BY, UPDATE */


SELECT
    ap.application_id,
    CONCAT(ad.first_name, ' ', ad.last_name) AS adopter_name,
    an.animal_name,
    s.shelter_name,
    ap.application_date,
    ap.status,
    CONCAT(e.first_name, ' ', e.last_name) AS reviewed_by
FROM Adoption_Applications ap
JOIN Adopters ad ON ap.adopter_id = ad.adopter_id
JOIN Animals an ON ap.animal_id = an.animal_id
JOIN Shelters s ON an.shelter_id = s.shelter_id
LEFT JOIN Employees e ON ap.reviewed_by = e.employee_id
ORDER BY ap.application_id;


SELECT status, COUNT(*) AS total_applications
FROM Adoption_Applications
GROUP BY status;


UPDATE Adoption_Applications
SET status = 'Approved',
    reviewed_by = 1,
    review_date = '2026-10-15'
WHERE application_id = 3;


SELECT *
FROM Adoption_Applications
WHERE application_id = 3;


/* Test ON UPDATE CASCADE with ROLLBACK */

START TRANSACTION;

-- Check original employee ID
SELECT application_id, reviewed_by
FROM Adoption_Applications
WHERE reviewed_by = 5;

-- Update employee ID
UPDATE Employees
SET employee_id = 50
WHERE employee_id = 5;

-- Check CASCADE effect
SELECT application_id, reviewed_by
FROM Adoption_Applications
WHERE reviewed_by = 50;

-- Undo the update
ROLLBACK;

-- Check that original values are restored
SELECT application_id, reviewed_by
FROM Adoption_Applications
WHERE reviewed_by = 5;


/* ===================================================================
   TRANSACTIONS
   =================================================================== */


/* Example 1: COMMIT */

SELECT COUNT(*) AS adopters_before
FROM Adopters;

START TRANSACTION;

INSERT INTO Adopters
(first_name, last_name, phone, email, city, address, registration_date)
VALUES
('Shahad', 'Alotaibi', '0551000005', 'shahad@email.com',
 'Abha', 'Al Khalidiyah', '2026-12-01');

SET @new_adopter = LAST_INSERT_ID();

INSERT INTO Adoption_Applications
(adopter_id, animal_id, application_date, status)
VALUES
(@new_adopter, 8, '2026-12-01', 'Pending');

COMMIT;

SELECT *
FROM Adoption_Applications
WHERE animal_id = 8;


/* Example 2: ROLLBACK */

SELECT application_id, adopter_id, animal_id, status
FROM Adoption_Applications
WHERE animal_id = 5;

START TRANSACTION;

UPDATE Adoption_Applications
SET status = 'Rejected',
    reviewed_by = 6,
    review_date = '2026-12-05'
WHERE application_id = 3;

UPDATE Adoption_Applications
SET status = 'Approved',
    reviewed_by = 6,
    review_date = '2026-12-05'
WHERE application_id = 4;

SELECT application_id, adopter_id, status
FROM Adoption_Applications
WHERE animal_id = 5;

ROLLBACK;

SELECT application_id, adopter_id, animal_id, status
FROM Adoption_Applications
WHERE animal_id = 5;
/* ===================================================================
   STUDENT 4 : Adoptions & Follow_Up + Triggers
   =================================================================== */

USE PawPath;


/* Tables */

CREATE TABLE Adoptions (
    adoption_id INT AUTO_INCREMENT,
    application_id INT NOT NULL,
    adoption_date DATE NOT NULL,
    adoption_fee DECIMAL(8,2) NOT NULL DEFAULT 0,

    CONSTRAINT pk_adoptions PRIMARY KEY (adoption_id),
    CONSTRAINT uq_adoption_application UNIQUE (application_id),
    CONSTRAINT chk_adoption_fee CHECK (adoption_fee >= 0),

    CONSTRAINT fk_adoption_application FOREIGN KEY (application_id)
        REFERENCES Adoption_Applications (application_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;


CREATE TABLE Follow_Up (
    followup_id INT AUTO_INCREMENT,
    adoption_id INT NOT NULL,
    employee_id INT NULL,
    followup_date DATE NOT NULL,
    animal_condition VARCHAR(20) NOT NULL,

    CONSTRAINT pk_followup PRIMARY KEY (followup_id),

    CONSTRAINT chk_animal_condition
        CHECK (animal_condition IN ('Good', 'Needs Attention', 'Poor')),

    CONSTRAINT fk_followup_adoption FOREIGN KEY (adoption_id)
        REFERENCES Adoptions (adoption_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT fk_followup_employee FOREIGN KEY (employee_id)
        REFERENCES Employees (employee_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL
) ENGINE=InnoDB;


/* Triggers */

DELIMITER //

-- Trigger 1: an adoption is allowed only for an Approved application
CREATE TRIGGER trg_check_application_approved
BEFORE INSERT ON Adoptions
FOR EACH ROW
BEGIN
    IF (SELECT status
        FROM Adoption_Applications
        WHERE application_id = NEW.application_id) <> 'Approved' THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Adoption not allowed: application is not Approved';
    END IF;
END //

-- Trigger 2: when an adoption is added, the animal becomes Adopted
CREATE TRIGGER trg_update_animal_status
AFTER INSERT ON Adoptions
FOR EACH ROW
BEGIN
    UPDATE Animals
    SET adoption_status = 'Adopted'
    WHERE animal_id = (SELECT animal_id
                       FROM Adoption_Applications
                       WHERE application_id = NEW.application_id);
END //

DELIMITER ;


/* Test Trigger 2: animal status before and after adoption */

-- Before: Luna and Rocky are Available
SELECT animal_id, animal_name, adoption_status
FROM Animals
WHERE animal_id IN (1, 5);

-- Applications 1 (Luna) and 3 (Rocky) are Approved
INSERT INTO Adoptions (application_id, adoption_date, adoption_fee)
VALUES
(1, '2026-09-10', 300.00),
(3, '2026-10-20', 450.00);

-- After: the trigger changed both to Adopted
SELECT animal_id, animal_name, adoption_status
FROM Animals
WHERE animal_id IN (1, 5);


/* Test Trigger 1: adoption for a Pending application is blocked
   Remove the -- and run it alone. Expected:
   Error 1644: Adoption not allowed: application is not Approved */

-- INSERT INTO Adoptions (application_id, adoption_date) VALUES (4, '2026-12-10');


/* Sample Data: Follow_Up */

INSERT INTO Follow_Up
(adoption_id, employee_id, followup_date, animal_condition)
VALUES
(1, 1, '2026-10-10', 'Good'),
(1, 3, '2026-11-10', 'Good'),
(2, 6, '2026-11-20', 'Needs Attention');


/* Tests: JOIN */

SELECT
    ad.adoption_id,
    CONCAT(a.first_name, ' ', a.last_name) AS adopter_name,
    an.animal_name,
    an.adoption_status,
    ad.adoption_date,
    f.followup_date,
    f.animal_condition
FROM Adoptions ad
JOIN Adoption_Applications ap ON ad.application_id = ap.application_id
JOIN Adopters a ON ap.adopter_id = a.adopter_id
JOIN Animals an ON ap.animal_id = an.animal_id
LEFT JOIN Follow_Up f ON ad.adoption_id = f.adoption_id
ORDER BY ad.adoption_id, f.followup_date;


SHOW TRIGGERS;


/* ===================================================================
   STUDENT 5 : Medical_Records & Vaccinations + Indexing & Views
   Run immediately after PawPath.sql (Students 1-4), on the same
   database, one time only.
   =================================================================== */

USE PawPath;


/* ===================================================================
   PART 1 : TABLES, SAMPLE DATA, VERIFICATION
   =================================================================== */

/* Tables */

CREATE TABLE Medical_Records (
    record_id INT AUTO_INCREMENT,
    animal_id INT NOT NULL,
    vet_id INT NULL,
    visit_date DATE NOT NULL,
    diagnosis VARCHAR(100) NOT NULL,
    treatment VARCHAR(200),

    CONSTRAINT pk_medical_records PRIMARY KEY (record_id),

    CONSTRAINT fk_medical_animal FOREIGN KEY (animal_id)
        REFERENCES Animals (animal_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT fk_medical_vet FOREIGN KEY (vet_id)
        REFERENCES Employees (employee_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL
) ENGINE=InnoDB;


CREATE TABLE Vaccinations (
    vaccination_id INT AUTO_INCREMENT,
    animal_id INT NOT NULL,
    vaccine_name VARCHAR(50) NOT NULL,
    vaccination_date DATE NOT NULL,
    next_due_date DATE NULL,

    CONSTRAINT pk_vaccinations PRIMARY KEY (vaccination_id),
    CONSTRAINT uq_animal_vaccine_date UNIQUE (animal_id, vaccine_name, vaccination_date),

    CONSTRAINT chk_next_due_date
        CHECK (next_due_date IS NULL OR next_due_date > vaccination_date),

    CONSTRAINT fk_vaccination_animal FOREIGN KEY (animal_id)
        REFERENCES Animals (animal_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;


/* Sample Data
   Animals:       1 Luna, 2 Max, 3 Milo, 4 Coco, 5 Rocky,
                  6 Daisy, 7 Bella, 8 Peanut, 9 Buddy, 10 Kiwi
   Veterinarians: 2 Noura Alotaibi, 6 Lama Aldosari */

INSERT INTO Medical_Records
(animal_id, vet_id, visit_date, diagnosis, treatment)
VALUES
(1, 2, '2026-08-15', 'General check-up', 'No treatment needed'),
(2, 2, '2026-08-20', 'Ear infection', 'Ear drops for 7 days'),
(3, 2, '2026-09-01', 'General check-up', 'No treatment needed'),
(4, 6, '2026-09-05', 'Feather loss', 'Vitamin supplements'),
(5, 6, '2026-09-12', 'Leg injury', 'Bandage and rest for 2 weeks'),
(6, 6, '2026-09-18', 'Dental check', 'Teeth trimming'),
(7, 2, '2026-10-02', 'Skin allergy', 'Antihistamine tablets'),
(9, 6, '2026-10-25', 'General check-up', 'No treatment needed'),
(5, 6, '2026-10-05', 'Follow-up on leg injury', 'Fully recovered');


INSERT INTO Vaccinations
(animal_id, vaccine_name, vaccination_date, next_due_date)
VALUES
(1, 'Rabies', '2026-03-10', '2027-03-10'),
(1, 'FVRCP', '2026-03-10', '2026-09-10'),
(2, 'Rabies', '2026-04-05', '2027-04-05'),
(2, 'DHPP', '2026-04-05', '2027-04-05'),
(3, 'FVRCP', '2026-06-01', '2026-12-01'),
(5, 'Rabies', '2026-05-20', '2027-05-20'),
(5, 'DHPP', '2026-05-20', '2026-11-20'),
(6, 'RHDV', '2026-07-15', '2027-07-15'),
(7, 'Rabies', '2026-08-01', '2027-08-01'),
(8, 'RHDV', '2026-08-10', '2027-08-10'),
(9, 'DHPP', '2026-09-01', '2026-12-20'),
(4, 'Polyomavirus', '2026-02-01', NULL);


/* Verification */

-- Medical records with animal and veterinarian names
SELECT
    m.record_id,
    an.animal_name,
    m.visit_date,
    m.diagnosis,
    m.treatment,
    CONCAT(e.first_name, ' ', e.last_name) AS veterinarian
FROM Medical_Records m
JOIN Animals an ON m.animal_id = an.animal_id
LEFT JOIN Employees e ON m.vet_id = e.employee_id
ORDER BY m.record_id;

-- Vaccinations with animal names
SELECT
    v.vaccination_id,
    an.animal_name,
    v.vaccine_name,
    v.vaccination_date,
    v.next_due_date
FROM Vaccinations v
JOIN Animals an ON v.animal_id = an.animal_id
ORDER BY v.vaccination_id;

-- Number of rows in each new table
SELECT
    (SELECT COUNT(*) FROM Medical_Records) AS medical_records,
    (SELECT COUNT(*) FROM Vaccinations) AS vaccinations;


/* Expected-error tests: remove the -- and run one at a time. */

-- (a) FOREIGN KEY: animal does not exist -> Error 1452
-- INSERT INTO Vaccinations (animal_id, vaccine_name, vaccination_date) VALUES (99, 'Rabies', '2026-12-01');

-- (b) CHECK: next due date before vaccination date -> Error 3819
-- INSERT INTO Vaccinations (animal_id, vaccine_name, vaccination_date, next_due_date) VALUES (3, 'Rabies', '2026-12-01', '2026-11-01');

-- (c) RESTRICT: delete an animal that has medical records -> Error 1451
-- DELETE FROM Animals WHERE animal_id = 6;


/* ===================================================================
   PART 2 : INDEXING
   =================================================================== */

USE PawPath;


/* Index 1: idx_vaccine_name on Vaccinations (vaccine_name)
   Use: find all animals that received a given vaccine.
   vaccine_name is a non-key column with repeated values, so this is
   a secondary index. */

-- Step 1: query and execution plan BEFORE the index
SELECT vaccination_id, animal_id, vaccine_name, next_due_date
FROM Vaccinations
WHERE vaccine_name = 'Rabies';

EXPLAIN
SELECT vaccination_id, animal_id, vaccine_name, next_due_date
FROM Vaccinations
WHERE vaccine_name = 'Rabies';

-- Step 2: create the index
CREATE INDEX idx_vaccine_name ON Vaccinations (vaccine_name);

-- Step 3: same query and execution plan AFTER the index
SELECT vaccination_id, animal_id, vaccine_name, next_due_date
FROM Vaccinations
WHERE vaccine_name = 'Rabies';

EXPLAIN
SELECT vaccination_id, animal_id, vaccine_name, next_due_date
FROM Vaccinations
WHERE vaccine_name = 'Rabies';

-- Step 4: show the indexes of the table
SHOW INDEX FROM Vaccinations;

-- Step 5: drop the index
DROP INDEX idx_vaccine_name ON Vaccinations;

-- Step 6: verify that the index was removed
SHOW INDEX FROM Vaccinations;

EXPLAIN
SELECT vaccination_id, animal_id, vaccine_name, next_due_date
FROM Vaccinations
WHERE vaccine_name = 'Rabies';

-- Step 7: recreate the index for the final database
CREATE INDEX idx_vaccine_name ON Vaccinations (vaccine_name);


/* Index 2: idx_diagnosis on Medical_Records (diagnosis)
   Use: find all medical records with a given diagnosis. */

-- Before
EXPLAIN
SELECT record_id, animal_id, visit_date, diagnosis
FROM Medical_Records
WHERE diagnosis = 'General check-up';

CREATE INDEX idx_diagnosis ON Medical_Records (diagnosis);

-- After
SELECT record_id, animal_id, visit_date, diagnosis
FROM Medical_Records
WHERE diagnosis = 'General check-up';

EXPLAIN
SELECT record_id, animal_id, visit_date, diagnosis
FROM Medical_Records
WHERE diagnosis = 'General check-up';

SHOW INDEX FROM Medical_Records;


/* ===================================================================
   PART 3 : VIEWS
   =================================================================== */

/* View 1: full medical history of each animal
   with its type, shelter and veterinarian */

CREATE VIEW vw_animal_medical_history AS
SELECT
    m.record_id,
    an.animal_id,
    an.animal_name,
    t.type_name,
    s.shelter_name,
    m.visit_date,
    m.diagnosis,
    m.treatment,
    CONCAT(e.first_name, ' ', e.last_name) AS veterinarian
FROM Medical_Records m
JOIN Animals an ON m.animal_id = an.animal_id
JOIN Animal_Types t ON an.type_id = t.type_id
JOIN Shelters s ON an.shelter_id = s.shelter_id
LEFT JOIN Employees e ON m.vet_id = e.employee_id;


/* View 2: vaccination schedule
   vaccination_status:
   Adopted   = animal already adopted (next dose is the owner's care),
   Completed = no next dose, Overdue = due date passed (CURDATE()),
   Upcoming  = due date today or later */

CREATE VIEW vw_vaccination_schedule AS
SELECT
    v.vaccination_id,
    an.animal_name,
    s.shelter_name,
    v.vaccine_name,
    v.vaccination_date,
    v.next_due_date,
    CASE
        WHEN an.adoption_status = 'Adopted' THEN 'Adopted'
        WHEN v.next_due_date IS NULL THEN 'Completed'
        WHEN v.next_due_date < CURDATE() THEN 'Overdue'
        ELSE 'Upcoming'
    END AS vaccination_status
FROM Vaccinations v
JOIN Animals an ON v.animal_id = an.animal_id
JOIN Shelters s ON an.shelter_id = s.shelter_id;


/* Test the views */

-- All medical records
SELECT * FROM vw_animal_medical_history
ORDER BY animal_name, visit_date;

-- Medical history of one animal (Rocky)
SELECT animal_name, visit_date, diagnosis, treatment, veterinarian
FROM vw_animal_medical_history
WHERE animal_name = 'Rocky'
ORDER BY visit_date;

-- Full vaccination schedule
SELECT * FROM vw_vaccination_schedule
ORDER BY next_due_date;

-- Overdue vaccinations only
SELECT animal_name, shelter_name, vaccine_name, next_due_date
FROM vw_vaccination_schedule
WHERE vaccination_status = 'Overdue'
ORDER BY next_due_date;

-- Verify: each view returns the same number of rows as its base table
SELECT
    (SELECT COUNT(*) FROM vw_animal_medical_history) AS history_view_rows,
    (SELECT COUNT(*) FROM Medical_Records) AS medical_records_rows,
    (SELECT COUNT(*) FROM vw_vaccination_schedule) AS schedule_view_rows,
    (SELECT COUNT(*) FROM Vaccinations) AS vaccinations_rows;

SHOW FULL TABLES WHERE Table_type = 'VIEW';