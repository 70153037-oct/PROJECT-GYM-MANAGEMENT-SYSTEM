-- ============================================
--   GYM MANAGEMENT SYSTEM
--   University of Lahore — Spring 2026
--   Course: Database Systems
-- ============================================
 
CREATE DATABASE IF NOT EXISTS gym_db;
USE gym_db;
 
-- ============================================
--         DDL — CREATE TABLES
-- ============================================
 
-- 1. Membership Plans
CREATE TABLE Membership_Plans (
    plan_id INT PRIMARY KEY AUTO_INCREMENT,
    plan_name VARCHAR(50) NOT NULL,
    duration_months INT NOT NULL,
    fee DECIMAL(10,2) NOT NULL,
    description TEXT
);
 
-- 2. Members
CREATE TABLE Members (
    member_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    age INT,
    gender VARCHAR(10),
    phone VARCHAR(15),
    address TEXT,
    joining_date DATE,
    status VARCHAR(20) DEFAULT 'Active'
);
 
-- 3. Trainers
CREATE TABLE Trainers (
    trainer_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100),
    phone VARCHAR(15),
    salary DECIMAL(10,2),
    hire_date DATE
);
 
-- 4. Member_Membership
CREATE TABLE Member_Membership (
    mm_id INT PRIMARY KEY AUTO_INCREMENT,
    member_id INT,
    plan_id INT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'Active',
    FOREIGN KEY (member_id) REFERENCES Members(member_id) ON DELETE CASCADE,
    FOREIGN KEY (plan_id) REFERENCES Membership_Plans(plan_id) ON DELETE CASCADE
);
 
-- 5. Trainer_Assignment
CREATE TABLE Trainer_Assignment (
    assignment_id INT PRIMARY KEY AUTO_INCREMENT,
    member_id INT,
    trainer_id INT,
    assigned_date DATE,
    FOREIGN KEY (member_id) REFERENCES Members(member_id) ON DELETE CASCADE,
    FOREIGN KEY (trainer_id) REFERENCES Trainers(trainer_id) ON DELETE CASCADE
);
 
-- 6. Payments
CREATE TABLE Payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    member_id INT,
    plan_id INT,
    amount DECIMAL(10,2),
    payment_date DATE,
    payment_method VARCHAR(30),
    FOREIGN KEY (member_id) REFERENCES Members(member_id) ON DELETE CASCADE,
    FOREIGN KEY (plan_id) REFERENCES Membership_Plans(plan_id) ON DELETE CASCADE
);
 
-- 7. Attendance
CREATE TABLE Attendance (
    attendance_id INT PRIMARY KEY AUTO_INCREMENT,
    member_id INT,
    check_in TIME,
    check_out TIME,
    date DATE,
    FOREIGN KEY (member_id) REFERENCES Members(member_id) ON DELETE CASCADE
);
 
-- 8. Equipment
CREATE TABLE Equipment (
    equipment_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    quantity INT,
    condition VARCHAR(30),
    purchase_date DATE
);
 
-- 9. Workout_Schedule
CREATE TABLE Workout_Schedule (
    schedule_id INT PRIMARY KEY AUTO_INCREMENT,
    member_id INT,
    trainer_id INT,
    day VARCHAR(20),
    exercise VARCHAR(100),
    sets INT,
    reps INT,
    FOREIGN KEY (member_id) REFERENCES Members(member_id) ON DELETE CASCADE,
    FOREIGN KEY (trainer_id) REFERENCES Trainers(trainer_id) ON DELETE CASCADE
);
 
-- 10. Membership_Renewal
CREATE TABLE Membership_Renewal (
    renewal_id INT PRIMARY KEY AUTO_INCREMENT,
    member_id INT,
    plan_id INT,
    renewal_date DATE,
    new_expiry_date DATE,
    FOREIGN KEY (member_id) REFERENCES Members(member_id) ON DELETE CASCADE,
    FOREIGN KEY (plan_id) REFERENCES Membership_Plans(plan_id) ON DELETE CASCADE
);
 
-- ============================================
--         DML — INSERT (Sample Data)
-- ============================================
 
-- Membership Plans
INSERT INTO Membership_Plans (plan_name, duration_months, fee, description) VALUES
('Monthly',   1,  2000.00, 'Basic 1 month plan'),
('Quarterly', 3,  5000.00, '3 months discounted plan'),
('Yearly',    12, 15000.00, 'Full year premium plan');
 
-- Members
INSERT INTO Members (name, age, gender, phone, address, joining_date, status) VALUES
('Ali Hassan',  22, 'Male',   '03001234567', 'Lahore', '2026-01-01', 'Active'),
('Sara Khan',   25, 'Female', '03111234567', 'Lahore', '2026-02-01', 'Active'),
('Usman Raza',  30, 'Male',   '03211234567', 'Lahore', '2026-01-15', 'Active'),
('Ayesha Noor', 28, 'Female', '03311234567', 'Lahore', '2026-03-01', 'Active'),
('Hamza Tariq', 26, 'Male',   '03411234567', 'Lahore', '2026-04-01', 'Inactive');
 
-- Trainers
INSERT INTO Trainers (name, specialization, phone, salary, hire_date) VALUES
('Bilal Ahmed', 'Weight Training', '03001112222', 35000.00, '2025-01-01'),
('Nadia Malik', 'Yoga & Cardio',   '03111112222', 30000.00, '2025-03-01'),
('Kamran Asif', 'CrossFit',        '03211112222', 32000.00, '2025-06-01');
 
-- Member_Membership
INSERT INTO Member_Membership (member_id, plan_id, start_date, end_date, status) VALUES
(1, 1, '2026-01-01', '2026-02-01', 'Active'),
(2, 2, '2026-02-01', '2026-05-01', 'Active'),
(3, 3, '2026-01-15', '2027-01-15', 'Active'),
(4, 1, '2026-03-01', '2026-04-01', 'Expired'),
(5, 2, '2026-04-01', '2026-07-01', 'Inactive');
 
-- Trainer_Assignment
INSERT INTO Trainer_Assignment (member_id, trainer_id, assigned_date) VALUES
(1, 1, '2026-01-01'),
(2, 2, '2026-02-01'),
(3, 1, '2026-01-15'),
(4, 3, '2026-03-01');
 
-- Payments
INSERT INTO Payments (member_id, plan_id, amount, payment_date, payment_method) VALUES
(1, 1,  2000.00,  '2026-01-01', 'Cash'),
(2, 2,  5000.00,  '2026-02-01', 'Bank Transfer'),
(3, 3,  15000.00, '2026-01-15', 'Cash'),
(4, 1,  2000.00,  '2026-03-01', 'Online');
 
-- Attendance
INSERT INTO Attendance (member_id, check_in, check_out, date) VALUES
(1, '08:00:00', '10:00:00', '2026-06-01'),
(2, '09:00:00', '11:00:00', '2026-06-01'),
(3, '07:30:00', '09:30:00', '2026-06-01'),
(1, '08:30:00', '10:30:00', '2026-06-02'),
(2, '09:15:00', '11:15:00', '2026-06-02');
 
-- Equipment
INSERT INTO Equipment (name, quantity, condition, purchase_date) VALUES
('Treadmill',    5,  'Working',      '2024-01-01'),
('Dumbbells Set',10, 'Working',      '2024-03-01'),
('Bench Press',  3,  'Under Repair', '2023-06-01'),
('Rowing Machine',2, 'Working',      '2024-05-01'),
('Elliptical',   4,  'Working',      '2024-02-01');
 
-- Workout_Schedule
INSERT INTO Workout_Schedule (member_id, trainer_id, day, exercise, sets, reps) VALUES
(1, 1, 'Monday',    'Chest Press',     4, 12),
(1, 1, 'Wednesday', 'Squats',          3, 15),
(1, 1, 'Friday',    'Deadlift',        3, 10),
(2, 2, 'Tuesday',   'Yoga Stretching', 2, 10),
(2, 2, 'Thursday',  'Cardio Run',      1, 30),
(3, 1, 'Monday',    'Pull Ups',        4, 10),
(3, 1, 'Wednesday', 'Shoulder Press',  3, 12);
 
-- Membership_Renewal
INSERT INTO Membership_Renewal (member_id, plan_id, renewal_date, new_expiry_date) VALUES
(4, 2, '2026-06-01', '2026-09-01'),
(5, 1, '2026-06-05', '2026-07-05');
 
-- ============================================
--     DML — SELECT & JOIN QUERIES (10 Features)
-- ============================================
 
-- Feature 1: Sare Active Members dekhna
SELECT * FROM Members WHERE status = 'Active';
 
-- Feature 2: Sare Plans aur unki fees dekhna
SELECT plan_name, duration_months, fee, description FROM Membership_Plans;
 
-- Feature 3: Member aur uska Trainer (JOIN)
SELECT 
    m.name      AS Member_Name,
    t.name      AS Trainer_Name,
    t.specialization,
    ta.assigned_date
FROM Trainer_Assignment ta
JOIN Members  m ON ta.member_id  = m.member_id
JOIN Trainers t ON ta.trainer_id = t.trainer_id;
 
-- Feature 4: Pending Payments (jo members ne payment nahi ki)
SELECT m.name, m.phone
FROM Members m
WHERE m.member_id NOT IN (SELECT member_id FROM Payments);
 
-- Feature 5: Kisi Member ki Attendance dekhna
SELECT 
    m.name,
    a.date,
    a.check_in,
    a.check_out
FROM Attendance a
JOIN Members m ON a.member_id = m.member_id
WHERE m.member_id = 1;
 
-- Feature 6: Equipment jo Repair mein hai
SELECT * FROM Equipment WHERE condition = 'Under Repair';
 
-- Feature 7: Kisi Member ka Workout Schedule
SELECT 
    m.name      AS Member,
    t.name      AS Trainer,
    ws.day,
    ws.exercise,
    ws.sets,
    ws.reps
FROM Workout_Schedule ws
JOIN Members  m ON ws.member_id  = m.member_id
JOIN Trainers t ON ws.trainer_id = t.trainer_id
WHERE ws.member_id = 1;
 
-- Feature 8: Expire hone wali Memberships
SELECT 
    m.name,
    mm.end_date,
    p.plan_name
FROM Member_Membership mm
JOIN Members          m ON mm.member_id = m.member_id
JOIN Membership_Plans p ON mm.plan_id   = p.plan_id
WHERE mm.end_date <= CURDATE();
 
-- Feature 9: Name se Member Search karna
SELECT * FROM Members WHERE name LIKE '%Ali%';
 
-- Feature 10: Trainer aur uske assigned Members ki list
SELECT 
    t.name AS Trainer_Name,
    t.specialization,
    m.name AS Member_Name,
    m.phone
FROM Trainer_Assignment ta
JOIN Trainers t ON ta.trainer_id = t.trainer_id
JOIN Members  m ON ta.member_id  = m.member_id;
 
-- ============================================
--         DML — UPDATE QUERIES
-- ============================================
 
-- Member ka phone number update karna
UPDATE Members SET phone = '03009999999' WHERE member_id = 1;
 
-- Membership status update karna
UPDATE Member_Membership SET status = 'Expired' WHERE mm_id = 1;
 
-- Trainer ki salary update karna
UPDATE Trainers SET salary = 40000.00 WHERE trainer_id = 1;
 
-- Equipment condition update karna (repair se working)
UPDATE Equipment SET condition = 'Working' WHERE equipment_id = 3;
 
-- Member ka status Inactive karna
UPDATE Members SET status = 'Inactive' WHERE member_id = 5;
 
-- ============================================
--         DML — DELETE QUERIES
-- ============================================
 
-- Kisi Member ko delete karna
DELETE FROM Members WHERE member_id = 5;
 
-- Equipment delete karna
DELETE FROM Equipment WHERE equipment_id = 3;
 
-- Trainer Assignment delete karna
DELETE FROM Trainer_Assignment WHERE assignment_id = 4;
 
-- ============================================
--         DCL — GRANT & REVOKE
-- ============================================
 
-- Admin ko sari permissions dena
GRANT ALL PRIVILEGES ON gym_db.* TO 'admin'@'localhost';
 
-- Trainer ko sirf SELECT ki permission dena
GRANT SELECT ON gym_db.Members          TO 'trainer'@'localhost';
GRANT SELECT ON gym_db.Workout_Schedule TO 'trainer'@'localhost';
 
-- Receptionist ko Members table pe INSERT aur SELECT dena
GRANT SELECT, INSERT ON gym_db.Members TO 'receptionist'@'localhost';
 
-- Permission wapas lena
REVOKE INSERT ON gym_db.Members FROM 'receptionist'@'localhost';
 
-- Permissions apply karna
FLUSH PRIVILEGES;
 
-- ============================================
--   END OF GYM MANAGEMENT SYSTEM
-- ============================================