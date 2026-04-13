-- ============================================================
--  Title   : STUDENT PERFORMANCE & ATTENDANCE TRACKER
--  File    : student_tracker.sql
--  Author  : Mukesh Kote
--  Student Id : 12011
--  DB      : MySQL 
-- ============================================================
 
-- ─────────────────────────────────────────────
--  DATABASE SETUP
-- ─────────────────────────────────────────────
DROP DATABASE IF EXISTS student_tracker;
CREATE DATABASE student_tracker
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;
 
USE student_tracker;
 
-- ============================================================
--  SECTION 1 ── TABLE CREATION WITH PRIMARY & FOREIGN KEYS
--              (Task 6 – High Weightage)
-- ============================================================
 
-- Table 1 : Departments
CREATE TABLE Departments (
    department_id   INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL
);

-- ------------------------------------------------------------------------------------------------------------------


-- Table 2 : Students
CREATE TABLE Students (
    student_id      INT AUTO_INCREMENT PRIMARY KEY,
    name            VARCHAR(100) NOT NULL,
    dob             DATE,
    gender          ENUM('Male','Female','Other'),
    email           VARCHAR(150) UNIQUE,
    phone_number    VARCHAR(15),
    address         TEXT,
    admission_date  DATE DEFAULT (CURRENT_DATE),
    department_id   INT,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
        ON DELETE SET NULL ON UPDATE CASCADE
);

-- ------------------------------------------------------------------------------------------------------------------
 
-- Table 3 : Faculty
CREATE TABLE Faculty (
    faculty_id      INT AUTO_INCREMENT PRIMARY KEY,
    name            VARCHAR(100) NOT NULL,
    email           VARCHAR(150) UNIQUE,
    phone_number    VARCHAR(15),
    experience_yrs  INT DEFAULT 0,          -- used in subquery Task 8
    department_id   INT,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
        ON DELETE SET NULL ON UPDATE CASCADE
);

-- ------------------------------------------------------------------------------------------------------------------
 
-- Table 4 : Courses
CREATE TABLE Courses (
    course_id       INT AUTO_INCREMENT PRIMARY KEY,
    course_name     VARCHAR(100) NOT NULL,
    credits         INT DEFAULT 3,
    faculty_id      INT
);

-- ------------------------------------------------------------------------------------------------------------------
 
-- Table 5 : Enrollments  
CREATE TABLE Enrollments (
    enrollment_id   INT AUTO_INCREMENT PRIMARY KEY,
    student_id      INT NOT NULL,
    course_id       INT NOT NULL,
    enrollment_date DATE DEFAULT (CURRENT_DATE) 
);

-- ------------------------------------------------------------------------------------------------------------------
 
-- Table 6 : Attendance
CREATE TABLE Attendance (
    attendance_id   INT AUTO_INCREMENT PRIMARY KEY,
    student_id      INT NOT NULL,
    course_id       INT NOT NULL,
    attendance_date DATE NOT NULL,
    status          ENUM('Present','Absent','Late') NOT NULL,
    FOREIGN KEY (student_id) REFERENCES Students(student_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (course_id)  REFERENCES Courses(course_id)
        ON DELETE CASCADE ON UPDATE CASCADE
);

-- ------------------------------------------------------------------------------------------------------------------
 
-- Table 7 : Grades
CREATE TABLE Grades (
    grade_id        INT AUTO_INCREMENT PRIMARY KEY,
    student_id      INT NOT NULL,
    course_id       INT NOT NULL,
    marks_obtained  DECIMAL(5,2) CHECK (marks_obtained BETWEEN 0 AND 100),
    grade           CHAR(2),               -- e.g. A+, B, C
    FOREIGN KEY (student_id) REFERENCES Students(student_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (course_id)  REFERENCES Courses(course_id)
        ON DELETE CASCADE ON UPDATE CASCADE
);

-- ------------------------------------------------------------------------------------------------------------------

-- ============================================================
--  SECTION 2 : SAMPLE DATA (INSERT)
-- ============================================================


-- 1.Departments
INSERT INTO Departments (department_name) VALUES
    ('Computer Science'), ('Mathematics'), ('Physics'), ('Commerce');

-- ------------------------------------------------------------------------------------------------------------------

-- 2.Faculty
INSERT INTO Faculty (name, email, phone_number, experience_yrs, department_id) VALUES
    ('Dr. Ramesh Sharma', 'ramesh@college.edu', '9876543210', 12, 1),
    ('Prof. Anita Patel',  'anita@college.edu',  '9876543211',  4, 1),
    ('Dr. Suresh Mehta',  'suresh@college.edu', '9876543212',  8, 2),
    ('Ms. Priya Singh',   NULL,                 '9876543213',  2, 3),
    ('Dr. Kavita Joshi',  'kavita@college.edu', '9876543214',  6, 4);

-- ------------------------------------------------------------------------------------------------------------------

-- 3.Students
INSERT INTO Students (name, dob, gender, email, phone_number, address, admission_date, department_id) VALUES
    ('  Aarav Shah  ', '2003-05-10','Male',  'aarav@mail.com', '9000000001','Ahmedabad',  '2022-06-01',1),
    ('Diya Patel',     '2003-08-22','Female','diya@mail.com',  '9000000002','Surat',      '2022-06-01',1),
    ('Rohan Verma',    '2002-11-30','Male',  'rohan@mail.com', '9000000003','Vadodara',   '2021-06-01',2),
    ('Sneha Gupta',    '2004-01-15','Female','sneha@mail.com', '9000000004','Rajkot',     '2023-06-01',3),
    ('Kiran Mehta',    '2003-03-20','Male',  'kiran@mail.com', '9000000005','Gandhinagar','2022-06-01',1),
    ('Pooja Sharma',   '2002-07-07','Female','pooja@mail.com', '9000000006','Ahmedabad',  '2021-06-01',4),
    ('Arjun Nair',     '2004-09-09','Male',  NULL,             '9000000007','Mumbai',     '2023-06-01',2),
    ('Meera Joshi',    '2003-12-25','Female','meera@mail.com', '9000000008','Pune',       '2022-06-01',1),
    ('Vivek Rao',      '2002-04-04','Male',  'vivek@mail.com', '9000000009','Chennai',    '2021-06-01',3),
    ('Anjali Singh',   '2004-06-18','Female','anjali@mail.com','9000000010','Delhi',      '2023-06-01',4);

-- ------------------------------------------------------------------------------------------------------------------

-- 4.Courses
INSERT INTO Courses (course_name, faculty_id) VALUES
    ('Database Management', 1),
    ('Data Structures',     2),
    ('Linear Algebra',      3),
    ('Quantum Physics',     NULL),
    ('Business Analytics',  5);

-- ------------------------------------------------------------------------------------------------------------------

-- 5.Enrollments
INSERT INTO Enrollments (student_id, course_id, enrollment_date) VALUES
    (1,1,'2022-07-01'),(1,2,'2022-07-01'),
    (2,1,'2022-07-01'),(2,2,'2022-07-01'),
    (3,3,'2021-07-01'),(3,2,'2021-07-01'),
    (4,4,'2023-07-01'),
    (5,1,'2022-07-01'),(5,2,'2022-07-01'),
    (6,5,'2021-07-01'),
    (7,3,'2023-07-01'),
    (8,1,'2022-07-01'),
    (9,4,'2021-07-01'),
    (10,5,'2023-07-01');

-- ------------------------------------------------------------------------------------------------------------------

-- 6.Attendance
INSERT INTO Attendance (student_id, course_id, attendance_date, status) VALUES
    (1,1,'2024-01-10','Present'),(1,1,'2024-01-17','Present'),(1,1,'2024-02-07','Absent'),
    (1,1,'2024-02-14','Present'),(1,1,'2024-03-06','Present'),(1,1,'2024-03-13','Present'),
    (2,1,'2024-01-10','Present'),(2,1,'2024-01-17','Absent'), (2,1,'2024-02-07','Absent'),
    (2,1,'2024-02-14','Late'),   (2,1,'2024-03-06','Present'),(2,1,'2024-03-13','Absent'),
    (3,3,'2024-01-11','Present'),(3,3,'2024-01-18','Absent'), (3,3,'2024-02-08','Absent'),
    (3,3,'2024-02-15','Absent'), (3,3,'2024-03-07','Absent'), (3,3,'2024-03-14','Absent'),
    (5,1,'2024-01-10','Present'),(5,1,'2024-01-17','Present'),(5,1,'2024-02-07','Present'),
    (5,1,'2024-02-14','Present'),(5,1,'2024-03-06','Late'),   (5,1,'2024-03-13','Present'),
    (8,1,'2024-01-10','Present'),(8,1,'2024-01-17','Present'),(8,1,'2024-02-07','Present'),
    (8,1,'2024-02-14','Absent'), (8,1,'2024-03-06','Present'),(8,1,'2024-03-13','Present');

-- ------------------------------------------------------------------------------------------------------------------

-- 7.Grades
INSERT INTO Grades (student_id, course_id, marks_obtained, grade) VALUES
    (1,1,92,'A+'),(1,2,78,'B+'),
    (2,1,85,'A'), (2,2,60,'C'),
    (3,3,45,'F'), (3,2,72,'B'),
    (5,1,95,'A+'),(5,2,88,'A'),
    (6,5,55,'C'),
    (8,1,70,'B'),
    (9,4,40,'F'),
    (10,5,82,'A');

-- ===================================================================================================================


USE student_tracker;

SHOW TABLES;

-- +---------------------------+
-- | Tables_in_student_tracker |
-- +---------------------------+
-- | attendance                |
-- | courses                   |
-- | departments               |
-- | enrollments               |
-- | faculty                   |
-- | grades                    |
-- | students                  |
-- +---------------------------+

-- ------------------------------------------------------------------------------------------------------------------

SELECT * FROM Departments;

-- +---------------+------------------+
-- | department_id | department_name  |
-- +---------------+------------------+
-- |             1 | Computer Science |
-- |             2 | Mathematics      |
-- |             3 | Physics          |
-- |             4 | Commerce         |
-- +---------------+------------------+
-- ------------------------------------------------------------------------------------------------------------------

SELECT * FROM Students;

-- +------------+----------------+------------+--------+-----------------+--------------+-------------+----------------+---------------+
-- | student_id | name           | dob        | gender | email           | phone_number | address     | admission_date | department_id |
-- +------------+----------------+------------+--------+-----------------+--------------+-------------+----------------+---------------+
-- |          1 |   Aarav Shah   | 2003-05-10 | Male   | aarav@mail.com  | 9000000001   | Ahmedabad   | 2022-06-01     |             1 |
-- |          2 | Diya Patel     | 2003-08-22 | Female | diya@mail.com   | 9000000002   | Surat       | 2022-06-01     |             1 |
-- |          3 | Rohan Verma    | 2002-11-30 | Male   | rohan@mail.com  | 9000000003   | Vadodara    | 2021-06-01     |             2 |
-- |          4 | Sneha Gupta    | 2004-01-15 | Female | sneha@mail.com  | 9000000004   | Rajkot      | 2023-06-01     |             3 |
-- |          5 | Kiran Mehta    | 2003-03-20 | Male   | kiran@mail.com  | 9000000005   | Gandhinagar | 2022-06-01     |             1 |
-- |          6 | Pooja Sharma   | 2002-07-07 | Female | pooja@mail.com  | 9000000006   | Ahmedabad   | 2021-06-01     |             4 |
-- |          7 | Arjun Nair     | 2004-09-09 | Male   | NULL            | 9000000007   | Mumbai      | 2023-06-01     |             2 |
-- |          8 | Meera Joshi    | 2003-12-25 | Female | meera@mail.com  | 9000000008   | Pune        | 2022-06-01     |             1 |
-- |          9 | Vivek Rao      | 2002-04-04 | Male   | vivek@mail.com  | 9000000009   | Chennai     | 2021-06-01     |             3 |
-- |         10 | Anjali Singh   | 2004-06-18 | Female | anjali@mail.com | 9000000010   | Delhi       | 2023-06-01     |             4 |
-- +------------+----------------+------------+--------+-----------------+--------------+-------------+----------------+---------------+

-- ------------------------------------------------------------------------------------------------------------------

SELECT * FROM Faculty;

-- +------------+-------------------+--------------------+--------------+----------------+---------------+
-- | faculty_id | name              | email              | phone_number | experience_yrs | department_id |
-- +------------+-------------------+--------------------+--------------+----------------+---------------+
-- |          1 | Dr. Ramesh Sharma | ramesh@college.edu | 9876543210   |             12 |             1 |
-- |          2 | Prof. Anita Patel | anita@college.edu  | 9876543211   |              4 |             1 |
-- |          3 | Dr. Suresh Mehta  | suresh@college.edu | 9876543212   |              8 |             2 |
-- |          4 | Ms. Priya Singh   | NULL               | 9876543213   |              2 |             3 |
-- |          5 | Dr. Kavita Joshi  | kavita@college.edu | 9876543214   |              6 |             4 |
-- +------------+-------------------+--------------------+--------------+----------------+---------------+

-- ------------------------------------------------------------------------------------------------------------------

SELECT * FROM Courses;

-- +-----------+---------------------+------------+
-- | course_id | course_name         | faculty_id |
-- +-----------+---------------------+------------+
-- |         1 | Database Management |          1 |
-- |         2 | Data Structures     |          2 |
-- |         3 | Linear Algebra      |          3 |
-- |         4 | Quantum Physics     |       NULL |
-- |         5 | Business Analytics  |          5 |
-- +-----------+---------------------+------------+

-- ------------------------------------------------------------------------------------------------------------------

SELECT * FROM Enrollments;

-- +---------------+------------+-----------+-----------------+
-- | enrollment_id | student_id | course_id | enrollment_date |
-- +---------------+------------+-----------+-----------------+
-- |             1 |          1 |         1 | 2022-07-01      |
-- |             2 |          1 |         2 | 2022-07-01      |
-- |             3 |          2 |         1 | 2022-07-01      |
-- |             4 |          2 |         2 | 2022-07-01      |
-- |             5 |          3 |         3 | 2021-07-01      |
-- |             6 |          3 |         2 | 2021-07-01      |
-- |             7 |          4 |         4 | 2023-07-01      |
-- |             8 |          5 |         1 | 2022-07-01      |
-- |             9 |          5 |         2 | 2022-07-01      |
-- |            10 |          6 |         5 | 2021-07-01      |
-- |            11 |          7 |         3 | 2023-07-01      |
-- |            12 |          8 |         1 | 2022-07-01      |
-- |            13 |          9 |         4 | 2021-07-01      |
-- |            14 |         10 |         5 | 2023-07-01      |
-- +---------------+------------+-----------+-----------------+

-- ------------------------------------------------------------------------------------------------------------------

SELECT * FROM Attendance;

-- +---------------+------------+-----------+-----------------+---------+
-- | attendance_id | student_id | course_id | attendance_date | status  |
-- +---------------+------------+-----------+-----------------+---------+
-- |             1 |          1 |         1 | 2024-01-10      | Present |
-- |             2 |          1 |         1 | 2024-01-17      | Present |
-- |             3 |          1 |         1 | 2024-02-07      | Absent  |
-- |             4 |          1 |         1 | 2024-02-14      | Present |
-- |             5 |          1 |         1 | 2024-03-06      | Present |
-- |             6 |          1 |         1 | 2024-03-13      | Present |
-- |             7 |          2 |         1 | 2024-01-10      | Present |
-- |             8 |          2 |         1 | 2024-01-17      | Absent  |
-- |             9 |          2 |         1 | 2024-02-07      | Absent  |
-- |            10 |          2 |         1 | 2024-02-14      | Late    |
-- |            11 |          2 |         1 | 2024-03-06      | Present |
-- |            12 |          2 |         1 | 2024-03-13      | Absent  |
-- |            13 |          3 |         3 | 2024-01-11      | Present |
-- |            14 |          3 |         3 | 2024-01-18      | Absent  |
-- |            15 |          3 |         3 | 2024-02-08      | Absent  |
-- |            16 |          3 |         3 | 2024-02-15      | Absent  |
-- |            17 |          3 |         3 | 2024-03-07      | Absent  |
-- |            18 |          3 |         3 | 2024-03-14      | Absent  |
-- |            19 |          5 |         1 | 2024-01-10      | Present |
-- |            20 |          5 |         1 | 2024-01-17      | Present |
-- |            21 |          5 |         1 | 2024-02-07      | Present |
-- |            22 |          5 |         1 | 2024-02-14      | Present |
-- |            23 |          5 |         1 | 2024-03-06      | Late    |
-- |            24 |          5 |         1 | 2024-03-13      | Present |
-- |            25 |          8 |         1 | 2024-01-10      | Present |
-- |            26 |          8 |         1 | 2024-01-17      | Present |
-- |            27 |          8 |         1 | 2024-02-07      | Present |
-- |            28 |          8 |         1 | 2024-02-14      | Absent  |
-- |            29 |          8 |         1 | 2024-03-06      | Present |
-- |            30 |          8 |         1 | 2024-03-13      | Present |
-- +---------------+------------+-----------+-----------------+---------+

-- ------------------------------------------------------------------------------------------------------------------

SELECT * FROM Grades;

-- +----------+------------+-----------+----------------+-------+
-- | grade_id | student_id | course_id | marks_obtained | grade |
-- +----------+------------+-----------+----------------+-------+
-- |        1 |          1 |         1 |          92.00 | A+    |
-- |        2 |          1 |         2 |          78.00 | B+    |
-- |        3 |          2 |         1 |          85.00 | A     |
-- |        4 |          2 |         2 |          60.00 | C     |
-- |        5 |          3 |         3 |          45.00 | F     |
-- |        6 |          3 |         2 |          72.00 | B     |
-- |        7 |          5 |         1 |          95.00 | A+    |
-- |        8 |          5 |         2 |          88.00 | A     |
-- |        9 |          6 |         5 |          55.00 | C     |
-- |       10 |          8 |         1 |          70.00 | B     |
-- |       11 |          9 |         4 |          40.00 | F     |
-- |       12 |         10 |         5 |          82.00 | A     |
-- +----------+------------+-----------+----------------+-------+

-- ==================================================================================================================



-- ============================================================
--  Tasks & Functionalities
-- ============================================================



-- ============================================================
--  1. Implement CRUD Operations (Low Weightage)
-- ============================================================


--  Insert new students, faculty members,courses, and enrollments into the system.

-- Insert Students
INSERT INTO Students (name, dob, gender, email, phone_number, address, department_id)
VALUES ('Rahul Kumar','2004-02-10','Male','rahul@mail.com','9999990001','Ahmedabad',1);




-- Insert Faculty
INSERT INTO Faculty (name, email, phone_number, experience_yrs, department_id)
VALUES ('Dr. Amit Shah','amit@college.edu','8888880001',5,1);




-- Insert Course
INSERT INTO Courses (course_name, faculty_id)
VALUES ('Machine Learning', 1);




-- Insert Enrollment
INSERT INTO Enrollments (student_id, course_id)
VALUES (1,3);

-- READ

SELECT * FROM Students;

-- +------------+----------------+------------+--------+-----------------+--------------+-------------+----------------+---------------+
-- | student_id | name           | dob        | gender | email           | phone_number | address     | admission_date | department_id |
-- +------------+----------------+------------+--------+-----------------+--------------+-------------+----------------+---------------+
-- |          1 |   Aarav Shah   | 2003-05-10 | Male   | aarav@mail.com  | 9000000001   | Ahmedabad   | 2022-06-01     |             1 |
-- |          2 | Diya Patel     | 2003-08-22 | Female | diya@mail.com   | 9000000002   | Surat       | 2022-06-01     |             1 |
-- |          3 | Rohan Verma    | 2002-11-30 | Male   | rohan@mail.com  | 9000000003   | Vadodara    | 2021-06-01     |             2 |
-- |          4 | Sneha Gupta    | 2004-01-15 | Female | sneha@mail.com  | 9000000004   | Rajkot      | 2023-06-01     |             3 |
-- |          5 | Kiran Mehta    | 2003-03-20 | Male   | kiran@mail.com  | 9000000005   | Gandhinagar | 2022-06-01     |             1 |
-- |          6 | Pooja Sharma   | 2002-07-07 | Female | pooja@mail.com  | 9000000006   | Ahmedabad   | 2021-06-01     |             4 |
-- |          7 | Arjun Nair     | 2004-09-09 | Male   | NULL            | 9000000007   | Mumbai      | 2023-06-01     |             2 |
-- |          8 | Meera Joshi    | 2003-12-25 | Female | meera@mail.com  | 9000000008   | Pune        | 2022-06-01     |             1 |
-- |          9 | Vivek Rao      | 2002-04-04 | Male   | vivek@mail.com  | 9000000009   | Chennai     | 2021-06-01     |             3 |
-- |         10 | Anjali Singh   | 2004-06-18 | Female | anjali@mail.com | 9000000010   | Delhi       | 2023-06-01     |             4 |
-- |         11 | Rahul Kumar    | 2004-02-10 | Male   | rahul@mail.com  | 9999990001   | Ahmedabad   | 2026-04-13     |             1 |
-- +------------+----------------+------------+--------+-----------------+--------------+-------------+----------------+---------------

SELECT * FROM Faculty;

-- +------------+-------------------+--------------------+--------------+----------------+---------------+
-- | faculty_id | name              | email              | phone_number | experience_yrs | department_id |
-- +------------+-------------------+--------------------+--------------+----------------+---------------+
-- |          1 | Dr. Ramesh Sharma | ramesh@college.edu | 9876543210   |             12 |             1 |
-- |          2 | Prof. Anita Patel | anita@college.edu  | 9876543211   |              4 |             1 |
-- |          3 | Dr. Suresh Mehta  | suresh@college.edu | 9876543212   |              8 |             2 |
-- |          4 | Ms. Priya Singh   | NULL               | 9876543213   |              2 |             3 |
-- |          5 | Dr. Kavita Joshi  | kavita@college.edu | 9876543214   |              6 |             4 |
-- |          6 | Dr. Amit Shah     | amit@college.edu   | 8888880001   |              5 |             1 |
-- +------------+-------------------+--------------------+--------------+----------------+---------------+

SELECT * FROM Courses;

-- +-----------+---------------------+------------+
-- | course_id | course_name         | faculty_id |
-- +-----------+---------------------+------------+
-- |         1 | Database Management |          1 |
-- |         2 | Data Structures     |          2 |
-- |         3 | Linear Algebra      |          3 |
-- |         4 | Quantum Physics     |       NULL |
-- |         5 | Business Analytics  |          5 |
-- |         6 | Machine Learning    |          1 |
-- +-----------+---------------------+------------+

SELECT * FROM Enrollments;

-- +---------------+------------+-----------+-----------------+
-- | enrollment_id | student_id | course_id | enrollment_date |
-- +---------------+------------+-----------+-----------------+
-- |             1 |          1 |         1 | 2022-07-01      |
-- |             2 |          1 |         2 | 2022-07-01      |
-- |             3 |          2 |         1 | 2022-07-01      |
-- |             4 |          2 |         2 | 2022-07-01      |
-- |             5 |          3 |         3 | 2021-07-01      |
-- |             6 |          3 |         2 | 2021-07-01      |
-- |             7 |          4 |         4 | 2023-07-01      |
-- |             8 |          5 |         1 | 2022-07-01      |
-- |             9 |          5 |         2 | 2022-07-01      |
-- |            10 |          6 |         5 | 2021-07-01      |
-- |            11 |          7 |         3 | 2023-07-01      |
-- |            12 |          8 |         1 | 2022-07-01      |
-- |            13 |          9 |         4 | 2021-07-01      |
-- |            14 |         10 |         5 | 2023-07-01      |
-- |            15 |          1 |         3 | 2026-04-13      |
-- +---------------+------------+-----------+-----------------+



-- Update student contact details

UPDATE Students
SET phone_number = '7777777777',
    address = 'New Ahmedabad'
WHERE email = 'rahul@mail.com';

SELECT * FROM Students WHERE email = 'rahul@mail.com';

-- +------------+-------------+------------+--------+----------------+--------------+---------------+----------------+---------------+
-- | student_id | name        | dob        | gender | email          | phone_number | address       | admission_date | department_id |
-- +------------+-------------+------------+--------+----------------+--------------+---------------+----------------+---------------+
-- |         11 | Rahul Kumar | 2004-02-10 | Male   | rahul@mail.com | 7777777777   | New Ahmedabad | 2026-04-13     |             1 |
-- +------------+-------------+------------+--------+----------------+--------------+---------------+----------------+---------------+

DELETE FROM Students
WHERE email = 'rahul@mail.com';

SELECT * FROM Students;

-- +------------+----------------+------------+--------+-----------------+--------------+-------------+----------------+---------------+
-- | student_id | name           | dob        | gender | email           | phone_number | address     | admission_date | department_id |
-- +------------+----------------+------------+--------+-----------------+--------------+-------------+----------------+---------------+
-- |          1 |   Aarav Shah   | 2003-05-10 | Male   | aarav@mail.com  | 9000000001   | Ahmedabad   | 2022-06-01     |             1 |
-- |          2 | Diya Patel     | 2003-08-22 | Female | diya@mail.com   | 9000000002   | Surat       | 2022-06-01     |             1 |
-- |          3 | Rohan Verma    | 2002-11-30 | Male   | rohan@mail.com  | 9000000003   | Vadodara    | 2021-06-01     |             2 |
-- |          4 | Sneha Gupta    | 2004-01-15 | Female | sneha@mail.com  | 9000000004   | Rajkot      | 2023-06-01     |             3 |
-- |          5 | Kiran Mehta    | 2003-03-20 | Male   | kiran@mail.com  | 9000000005   | Gandhinagar | 2022-06-01     |             1 |
-- |          6 | Pooja Sharma   | 2002-07-07 | Female | pooja@mail.com  | 9000000006   | Ahmedabad   | 2021-06-01     |             4 |
-- |          7 | Arjun Nair     | 2004-09-09 | Male   | NULL            | 9000000007   | Mumbai      | 2023-06-01     |             2 |
-- |          8 | Meera Joshi    | 2003-12-25 | Female | meera@mail.com  | 9000000008   | Pune        | 2022-06-01     |             1 |
-- |          9 | Vivek Rao      | 2002-04-04 | Male   | vivek@mail.com  | 9000000009   | Chennai     | 2021-06-01     |             3 |
-- |         10 | Anjali Singh   | 2004-06-18 | Female | anjali@mail.com | 9000000010   | Delhi       | 2023-06-01     |             4 |
-- +------------+----------------+------------+--------+-----------------+--------------+-------------+----------------+---------------+


-- ====================================================================================================================================================



-- ============================================================
--  2. Use SQL Clauses (WHERE, HAVING, LIMIT) (Low Weightage)
-- ============================================================


-- Get students enrolled in the Computer Science Department

SELECT s.student_id, TRIM(s.name) AS student_name, d.department_name
FROM Students s
JOIN Departments d ON s.department_id = d.department_id
WHERE d.department_name = 'Computer Science';

-- +------------+--------------+------------------+
-- | student_id | student_name | department_name  |
-- +------------+--------------+------------------+
-- |          1 | Aarav Shah   | Computer Science |
-- |          2 | Diya Patel   | Computer Science |
-- |          5 | Kiran Mehta  | Computer Science |
-- |          8 | Meera Joshi  | Computer Science |
-- +------------+--------------+------------------+


-- Retrieve the top 10 highest-scoring students
SELECT TRIM(s.name) AS student_name, c.course_name, g.marks_obtained
FROM Grades g
JOIN Students s ON g.student_id = s.student_id
JOIN Courses c ON g.course_id = c.course_id
ORDER BY g.marks_obtained DESC
LIMIT 10;

-- +--------------+---------------------+----------------+
-- | student_name | course_name         | marks_obtained |
-- +--------------+---------------------+----------------+
-- | Kiran Mehta  | Database Management |          95.00 |
-- | Aarav Shah   | Database Management |          92.00 |
-- | Kiran Mehta  | Data Structures     |          88.00 |
-- | Diya Patel   | Database Management |          85.00 |
-- | Anjali Singh | Business Analytics  |          82.00 |
-- | Aarav Shah   | Data Structures     |          78.00 |
-- | Rohan Verma  | Data Structures     |          72.00 |
-- | Meera Joshi  | Database Management |          70.00 |
-- | Diya Patel   | Data Structures     |          60.00 |
-- | Pooja Sharma | Business Analytics  |          55.00 |
-- +--------------+---------------------+----------------+


-- Find students with attendance below 75%

SELECT s.student_id, TRIM(s.name) AS student_name,
ROUND(SUM(a.status='Present')*100.0/COUNT(*),2) AS attendance_pct
FROM Attendance a
JOIN Students s ON a.student_id = s.student_id
GROUP BY s.student_id, s.name
HAVING attendance_pct < 75;

-- +------------+--------------+----------------+
-- | student_id | student_name | attendance_pct |
-- +------------+--------------+----------------+
-- |          2 | Diya Patel   |          33.33 |
-- |          3 | Rohan Verma  |          16.67 |
-- +------------+--------------+----------------+

-- ====================================================================================================================================================


-- ============================================================
-- 3. Apply SQL Operators (AND, OR, NOT) (Medium Weightage)
-- ============================================================

-- Retrieve students who have attendance below 50% AND are failing.

SELECT TRIM(s.name) AS student_name
FROM Students s
JOIN Attendance a ON s.student_id = a.student_id
JOIN Grades g ON s.student_id = g.student_id
GROUP BY s.student_id, s.name
HAVING (SUM(a.status='Present')*100.0/COUNT(a.attendance_id)) < 50
AND MIN(g.marks_obtained) < 40;

-- +--------------+
-- | student_name |
-- +--------------+
-- +--------------+
-- Empty set (0 rows)



-- Find students who scored above 90 OR have perfect attendance.

SELECT DISTINCT TRIM(s.name) AS student_name
FROM Students s
LEFT JOIN Grades g ON s.student_id = g.student_id
LEFT JOIN Attendance a ON s.student_id = a.student_id
GROUP BY s.student_id, s.name
HAVING MAX(g.marks_obtained) > 90
OR (SUM(a.status='Present')*100.0/COUNT(a.attendance_id)) = 100;

-- +--------------+
-- | student_name |
-- +--------------+
-- | Aarav Shah   |
-- | Kiran Mehta  |
-- +--------------+

-- List faculty members NOT assigned to any course.

SELECT name
FROM Faculty
WHERE faculty_id NOT IN (
    SELECT faculty_id FROM Courses WHERE faculty_id IS NOT NULL
);

-- +-----------------+
-- | name            |
-- +-----------------+
-- | Ms. Priya Singh |
-- | Dr. Amit Shah   |
-- +-----------------+


-- ====================================================================================================================================================



-- ============================================================
-- 4. Sorting & Grouping Data (ORDER BY, GROUP BY) (Medium Weightage)
-- ============================================================


-- List students alphabetically by name.

SELECT TRIM(name) AS student_name
FROM Students
ORDER BY student_name ASC;

-- +--------------+
-- | student_name |
-- +--------------+
-- | Aarav Shah   |
-- | Anjali Singh |
-- | Arjun Nair   |
-- | Diya Patel   |
-- | Kiran Mehta  |
-- | Meera Joshi  |
-- | Pooja Sharma |
-- | Rohan Verma  |
-- | Sneha Gupta  |
-- | Vivek Rao    |
-- +--------------+


-- Count the number of students enrolled in each department

SELECT d.department_name, COUNT(s.student_id) AS total_students
FROM Departments d
LEFT JOIN Students s ON d.department_id = s.department_id
GROUP BY d.department_name;

-- +------------------+----------------+
-- | department_name  | total_students |
-- +------------------+----------------+
-- | Computer Science |              4 |
-- | Mathematics      |              2 |
-- | Physics          |              2 |
-- | Commerce         |              2 |
-- +------------------+----------------+


-- Show the average marks per course.

SELECT c.course_name, AVG(g.marks_obtained) AS avg_marks
FROM Courses c
JOIN Grades g ON c.course_id = g.course_id
GROUP BY c.course_name;

-- +---------------------+-----------+
-- | course_name         | avg_marks |
-- +---------------------+-----------+
-- | Database Management | 85.500000 |
-- | Data Structures     | 74.500000 |
-- | Linear Algebra      | 45.000000 |
-- | Business Analytics  | 68.500000 |
-- | Quantum Physics     | 40.000000 |
-- +---------------------+-----------+

-- ====================================================================================================================================================


-- ============================================================
-- 5. Use Aggregate Functions (SUM, AVG, MAX, MIN, COUNT) (High Weightage)
-- ============================================================

-- Find the average attendance percentage of students.

SELECT s.student_id, TRIM(s.name) AS student_name,
ROUND(SUM(a.status='Present')*100.0/COUNT(*),2) AS attendance_percentage
FROM Attendance a
JOIN Students s ON a.student_id = s.student_id
GROUP BY s.student_id, s.name;

-- +------------+--------------+-----------------------+
-- | student_id | student_name | attendance_percentage |
-- +------------+--------------+-----------------------+
-- |          1 | Aarav Shah   |                 83.33 |
-- |          2 | Diya Patel   |                 33.33 |
-- |          3 | Rohan Verma  |                 16.67 |
-- |          5 | Kiran Mehta  |                 83.33 |
-- |          8 | Meera Joshi  |                 83.33 |
-- +------------+--------------+-----------------------+


-- Identify the highest and lowest marks obtained in each course.

SELECT c.course_name,
MAX(g.marks_obtained) AS highest_marks,
MIN(g.marks_obtained) AS lowest_marks
FROM Courses c
JOIN Grades g ON c.course_id = g.course_id
GROUP BY c.course_name;

-- +---------------------+---------------+--------------+
-- | course_name         | highest_marks | lowest_marks |
-- +---------------------+---------------+--------------+
-- | Database Management |         95.00 |        70.00 |
-- | Data Structures     |         88.00 |        60.00 |
-- | Linear Algebra      |         45.00 |        45.00 |
-- | Business Analytics  |         82.00 |        55.00 |
-- | Quantum Physics     |         40.00 |        40.00 |
-- +---------------------+---------------+--------------+



-- Calculate the total number of students per department.

SELECT d.department_name, COUNT(s.student_id) AS total_students
FROM Departments d
LEFT JOIN Students s ON d.department_id = s.department_id
GROUP BY d.department_name;

-- +------------------+----------------+
-- | department_name  | total_students |
-- +------------------+----------------+
-- | Computer Science |              4 |
-- | Mathematics      |              2 |
-- | Physics          |              2 |
-- | Commerce         |              2 |
-- +------------------+----------------+


-- ====================================================================================================================================================



-- ============================================================
-- 6. Establish Primary & Foreign Key Relationships (FINAL FIX)
-- ============================================================


SHOW INDEX FROM Enrollments;

-- Ensure that students cannot enroll in the same course multiple times.
SELECT CONSTRAINT_NAME, TABLE_NAME, COLUMN_NAME 
FROM information_schema.KEY_COLUMN_USAGE 
WHERE TABLE_SCHEMA = 'student_tracker';

-- +-------------+------------+-------------------+--------------+---------------+-----------+-------------+----------+--------+------+------------+---------+---------------+---------+------------+
-- | Table       | Non_unique | Key_name          | Seq_in_index | Column_name   | Collation | Cardinality | Sub_part | Packed | Null | Index_type | Comment | Index_comment | Visible | Expression |
-- +-------------+------------+-------------------+--------------+---------------+-----------+-------------+----------+--------+------+------------+---------+---------------+---------+------------+
-- | enrollments |          0 | PRIMARY           |            1 | enrollment_id | A         |          15 |     NULL |   NULL |      | BTREE      |         |               | YES     | NULL       |
-- | enrollments |          0 | uq_student_course |            1 | student_id    | A         |          10 |     NULL |   NULL |      | BTREE      |         |               | YES     | NULL       |
-- | enrollments |          0 | uq_student_course |            2 | course_id     | A         |          15 |     NULL |   NULL |      | BTREE      |         |               | YES     | NULL       |
-- | enrollments |          1 | fk_enr_course     |            1 | course_id     | A         |           5 |     NULL |   NULL |      | BTREE      |         |               | YES     | NULL       |
-- +-------------+------------+-------------------+--------------+---------------+-----------+-------------+----------+--------+------+------------+---------+---------------+---------+------------+


-- Link faculty members to the courses they teach.
ALTER TABLE Enrollments ADD CONSTRAINT uq_student_course UNIQUE (student_id, course_id);
ALTER TABLE Enrollments ADD CONSTRAINT fk_enr_student FOREIGN KEY (student_id) REFERENCES Students(student_id) ON DELETE CASCADE;
ALTER TABLE Enrollments ADD CONSTRAINT fk_enr_course FOREIGN KEY (course_id) REFERENCES Courses(course_id) ON DELETE CASCADE;
ALTER TABLE Courses ADD CONSTRAINT fk_courses_faculty FOREIGN KEY (faculty_id) REFERENCES Faculty(faculty_id) ON DELETE SET NULL;

-- +--------------------+-------------+---------------+
-- | CONSTRAINT_NAME    | TABLE_NAME  | COLUMN_NAME   |
-- +--------------------+-------------+---------------+
-- | PRIMARY            | attendance  | attendance_id |
-- | attendance_ibfk_1  | attendance  | student_id    |
-- | attendance_ibfk_2  | attendance  | course_id     |
-- | PRIMARY            | courses     | course_id     |
-- | fk_courses_faculty | courses     | faculty_id    |
-- | PRIMARY            | departments | department_id |
-- | PRIMARY            | enrollments | enrollment_id |
-- | uq_student_course  | enrollments | student_id    |
-- | uq_student_course  | enrollments | course_id     |
-- | fk_enr_course      | enrollments | course_id     |
-- | fk_enr_student     | enrollments | student_id    |
-- | email              | faculty     | email         |
-- | PRIMARY            | faculty     | faculty_id    |
-- | faculty_ibfk_1     | faculty     | department_id |
-- | PRIMARY            | grades      | grade_id      |
-- | grades_ibfk_1      | grades      | student_id    |
-- | grades_ibfk_2      | grades      | course_id     |
-- | email              | students    | email         |
-- | PRIMARY            | students    | student_id    |
-- | students_ibfk_1    | students    | department_id |
-- +--------------------+-------------+---------------+



-- ====================================================================================================================================================



-- ============================================================
-- 7. Implement Joins (High Weightage)
-- ============================================================

-- Retrieve student details along with their department using INNER JOIN.

SELECT s.student_id,
       TRIM(s.name) AS student_name,
       d.department_name
FROM Students s
INNER JOIN Departments d
ON s.department_id = d.department_id;

-- +------------+--------------+------------------+
-- | student_id | student_name | department_name  |
-- +------------+--------------+------------------+
-- |          1 | Aarav Shah   | Computer Science |
-- |          2 | Diya Patel   | Computer Science |
-- |          5 | Kiran Mehta  | Computer Science |
-- |          8 | Meera Joshi  | Computer Science |
-- |          3 | Rohan Verma  | Mathematics      |
-- |          7 | Arjun Nair   | Mathematics      |
-- |          4 | Sneha Gupta  | Physics          |
-- |          9 | Vivek Rao    | Physics          |
-- |          6 | Pooja Sharma | Commerce         |
-- |         10 | Anjali Singh | Commerce         |
-- +------------+--------------+------------------+



-- Get a list of students who have not enrolled in any course using LEFT JOIN.

SELECT s.student_id,
       TRIM(s.name) AS student_name
FROM Students s
LEFT JOIN Enrollments e
ON s.student_id = e.student_id
WHERE e.student_id IS NULL;

-- +------------+--------------+
-- | student_id | student_name |
-- +------------+--------------+
-- +------------+--------------+
-- Empty set (0 rows)


-- List courses that have no faculty assigned using RIGHT JOIN.

SELECT c.course_id,
       c.course_name
FROM Courses c
LEFT JOIN Faculty f
ON c.faculty_id = f.faculty_id
WHERE c.faculty_id IS NULL;

-- +-----------+-----------------+
-- | course_id | course_name     |
-- +-----------+-----------------+
-- |         4 | Quantum Physics |
-- +-----------+-----------------+


-- Show students without grades using FULL OUTER JOIN.

SELECT s.student_id,
       TRIM(s.name) AS student_name
FROM Students s
LEFT JOIN Grades g
ON s.student_id = g.student_id

UNION

SELECT s.student_id,
       TRIM(s.name) AS student_name
FROM Students s
RIGHT JOIN Grades g
ON s.student_id = g.student_id
WHERE g.student_id IS NULL;

-- +------------+--------------+
-- | student_id | student_name |
-- +------------+--------------+
-- |          1 | Aarav Shah   |
-- |          2 | Diya Patel   |
-- |          3 | Rohan Verma  |
-- |          4 | Sneha Gupta  |
-- |          5 | Kiran Mehta  |
-- |          6 | Pooja Sharma |
-- |          7 | Arjun Nair   |
-- |          8 | Meera Joshi  |
-- |          9 | Vivek Rao    |
-- |         10 | Anjali Singh |
-- +------------+--------------+


-- ====================================================================================================================================================



-- ============================================================
-- 8. Use Subqueries (High Weightage)
-- ============================================================


-- Find students with marks above the average score.

SELECT DISTINCT TRIM(s.name) AS student_name,
       g.marks_obtained
FROM Students s
JOIN Grades g ON s.student_id = g.student_id
WHERE g.marks_obtained > (
    SELECT AVG(marks_obtained)
    FROM Grades
);

-- +--------------+----------------+
-- | student_name | marks_obtained |
-- +--------------+----------------+
-- | Aarav Shah   |          92.00 |
-- | Aarav Shah   |          78.00 |
-- | Diya Patel   |          85.00 |
-- | Rohan Verma  |          72.00 |
-- | Kiran Mehta  |          95.00 |
-- | Kiran Mehta  |          88.00 |
-- | Anjali Singh |          82.00 |
-- +--------------+----------------+


-- Retrieve courses taught by faculty members with at least 5 years of experience.

SELECT c.course_name,
       f.name AS faculty_name,
       f.experience_yrs
FROM Courses c
JOIN Faculty f ON c.faculty_id = f.faculty_id
WHERE f.faculty_id IN (
    SELECT faculty_id
    FROM Faculty
    WHERE experience_yrs >= 5
);

-- +---------------------+-------------------+----------------+
-- | course_name         | faculty_name      | experience_yrs |
-- +---------------------+-------------------+----------------+
-- | Database Management | Dr. Ramesh Sharma |             12 |
-- | Machine Learning    | Dr. Ramesh Sharma |             12 |
-- | Linear Algebra      | Dr. Suresh Mehta  |              8 |
-- | Business Analytics  | Dr. Kavita Joshi  |              6 |
-- +---------------------+-------------------+----------------+


-- Identify students who have missed more than 10 classes.

SELECT TRIM(s.name) AS student_name,
       COUNT(*) AS total_absent
FROM Students s
JOIN Attendance a ON s.student_id = a.student_id
WHERE a.status = 'Absent'
GROUP BY s.student_id, s.name
HAVING COUNT(*) > (
    SELECT 10
);

-- +--------------+--------------+
-- | student_name | total_absent |
-- +--------------+--------------+
-- +--------------+--------------+
-- Empty set (0 rows)


-- ====================================================================================================================================================


-- ============================================================
-- 9. Implement Date & Time Functions (High Weightage)
-- ============================================================


--  Extract the month from attendance_date to analyze attendance trends.

SELECT student_id,
       course_id,
       attendance_date,
       MONTH(attendance_date) AS month
FROM Attendance;

-- +------------+-----------+-----------------+-------+
-- | student_id | course_id | attendance_date | month |
-- +------------+-----------+-----------------+-------+
-- |          1 |         1 | 2024-01-10      |     1 |
-- |          1 |         1 | 2024-01-17      |     1 |
-- |          1 |         1 | 2024-02-07      |     2 |
-- |          1 |         1 | 2024-02-14      |     2 |
-- |          1 |         1 | 2024-03-06      |     3 |
-- |          1 |         1 | 2024-03-13      |     3 |
-- |          2 |         1 | 2024-01-10      |     1 |
-- |          2 |         1 | 2024-01-17      |     1 |
-- |          2 |         1 | 2024-02-07      |     2 |
-- |          2 |         1 | 2024-02-14      |     2 |
-- |          2 |         1 | 2024-03-06      |     3 |
-- |          2 |         1 | 2024-03-13      |     3 |
-- |          3 |         3 | 2024-01-11      |     1 |
-- |          3 |         3 | 2024-01-18      |     1 |
-- |          3 |         3 | 2024-02-08      |     2 |
-- |          3 |         3 | 2024-02-15      |     2 |
-- |          3 |         3 | 2024-03-07      |     3 |
-- |          3 |         3 | 2024-03-14      |     3 |
-- |          5 |         1 | 2024-01-10      |     1 |
-- |          5 |         1 | 2024-01-17      |     1 |
-- |          5 |         1 | 2024-02-07      |     2 |
-- |          5 |         1 | 2024-02-14      |     2 |
-- |          5 |         1 | 2024-03-06      |     3 |
-- |          5 |         1 | 2024-03-13      |     3 |
-- |          8 |         1 | 2024-01-10      |     1 |
-- |          8 |         1 | 2024-01-17      |     1 |
-- |          8 |         1 | 2024-02-07      |     2 |
-- |          8 |         1 | 2024-02-14      |     2 |
-- |          8 |         1 | 2024-03-06      |     3 |
-- |          8 |         1 | 2024-03-13      |     3 |
-- +------------+-----------+-----------------+-------+


--  Calculate the number of years since a student's admission.

SELECT student_id,
       TRIM(name) AS student_name,
       admission_date,
       TIMESTAMPDIFF(YEAR, admission_date, CURDATE()) AS years_since_admission
FROM Students;

-- +------------+--------------+----------------+-----------------------+
-- | student_id | student_name | admission_date | years_since_admission |
-- +------------+--------------+----------------+-----------------------+
-- |          1 | Aarav Shah   | 2022-06-01     |                     3 |
-- |          2 | Diya Patel   | 2022-06-01     |                     3 |
-- |          3 | Rohan Verma  | 2021-06-01     |                     4 |
-- |          4 | Sneha Gupta  | 2023-06-01     |                     2 |
-- |          5 | Kiran Mehta  | 2022-06-01     |                     3 |
-- |          6 | Pooja Sharma | 2021-06-01     |                     4 |
-- |          7 | Arjun Nair   | 2023-06-01     |                     2 |
-- |          8 | Meera Joshi  | 2022-06-01     |                     3 |
-- |          9 | Vivek Rao    | 2021-06-01     |                     4 |
-- |         10 | Anjali Singh | 2023-06-01     |                     2 |
-- +------------+--------------+----------------+-----------------------+


--  Format attendance_date as DD-MM-YYYY.

SELECT student_id,
       course_id,
       DATE_FORMAT(attendance_date, '%d-%m-%Y') AS formatted_date,
       status
FROM Attendance;

-- +------------+-----------+----------------+---------+
-- | student_id | course_id | formatted_date | status  |
-- +------------+-----------+----------------+---------+
-- |          1 |         1 | 10-01-2024     | Present |
-- |          1 |         1 | 17-01-2024     | Present |
-- |          1 |         1 | 07-02-2024     | Absent  |
-- |          1 |         1 | 14-02-2024     | Present |
-- |          1 |         1 | 06-03-2024     | Present |
-- |          1 |         1 | 13-03-2024     | Present |
-- |          2 |         1 | 10-01-2024     | Present |
-- |          2 |         1 | 17-01-2024     | Absent  |
-- |          2 |         1 | 07-02-2024     | Absent  |
-- |          2 |         1 | 14-02-2024     | Late    |
-- |          2 |         1 | 06-03-2024     | Present |
-- |          2 |         1 | 13-03-2024     | Absent  |
-- |          3 |         3 | 11-01-2024     | Present |
-- |          3 |         3 | 18-01-2024     | Absent  |
-- |          3 |         3 | 08-02-2024     | Absent  |
-- |          3 |         3 | 15-02-2024     | Absent  |
-- |          3 |         3 | 07-03-2024     | Absent  |
-- |          3 |         3 | 14-03-2024     | Absent  |
-- |          5 |         1 | 10-01-2024     | Present |
-- |          5 |         1 | 17-01-2024     | Present |
-- |          5 |         1 | 07-02-2024     | Present |
-- |          5 |         1 | 14-02-2024     | Present |
-- |          5 |         1 | 06-03-2024     | Late    |
-- |          5 |         1 | 13-03-2024     | Present |
-- |          8 |         1 | 10-01-2024     | Present |
-- |          8 |         1 | 17-01-2024     | Present |
-- |          8 |         1 | 07-02-2024     | Present |
-- |          8 |         1 | 14-02-2024     | Absent  |
-- |          8 |         1 | 06-03-2024     | Present |
-- |          8 |         1 | 13-03-2024     | Present |
-- +------------+-----------+----------------+---------+


-- ====================================================================================================================================================



-- ============================================================
-- 10. Use String Manipulation Functions (High Weightage)
-- ============================================================



--  Convert all faculty names to uppercase.

SELECT faculty_id,
       UPPER(name) AS faculty_name
FROM Faculty;

-- +------------+-------------------+
-- | faculty_id | faculty_name      |
-- +------------+-------------------+
-- |          1 | DR. RAMESH SHARMA |
-- |          2 | PROF. ANITA PATEL |
-- |          3 | DR. SURESH MEHTA  |
-- |          4 | MS. PRIYA SINGH   |
-- |          5 | DR. KAVITA JOSHI  |
-- |          6 | DR. AMIT SHAH     |
-- +------------+-------------------+

--  Trim unnecessary spaces from student names.

SELECT student_id,
       TRIM(name) AS student_name
FROM Students;

-- +------------+--------------+
-- | student_id | student_name |
-- +------------+--------------+
-- |          1 | Aarav Shah   |
-- |          2 | Diya Patel   |
-- |          3 | Rohan Verma  |
-- |          4 | Sneha Gupta  |
-- |          5 | Kiran Mehta  |
-- |          6 | Pooja Sharma |
-- |          7 | Arjun Nair   |
-- |          8 | Meera Joshi  |
-- |          9 | Vivek Rao    |
-- |         10 | Anjali Singh |
-- +------------+--------------+


--  Replace NULL email fields with "Email Not Provided".

SELECT student_id,
       TRIM(name) AS student_name,
       IFNULL(email, 'Email Not Provided') AS email
FROM Students;

-- +------------+--------------+--------------------+
-- | student_id | student_name | email              |
-- +------------+--------------+--------------------+
-- |          1 | Aarav Shah   | aarav@mail.com     |
-- |          2 | Diya Patel   | diya@mail.com      |
-- |          3 | Rohan Verma  | rohan@mail.com     |
-- |          4 | Sneha Gupta  | sneha@mail.com     |
-- |          5 | Kiran Mehta  | kiran@mail.com     |
-- |          6 | Pooja Sharma | pooja@mail.com     |
-- |          7 | Arjun Nair   | Email Not Provided |
-- |          8 | Meera Joshi  | meera@mail.com     |
-- |          9 | Vivek Rao    | vivek@mail.com     |
-- |         10 | Anjali Singh | anjali@mail.com    |
-- +------------+--------------+--------------------+


-- ====================================================================================================================================================



-- ============================================================
-- 11. Implement Window Functions (Very High Weightage)
-- ============================================================




--  Rank students based on their overall marks.

SELECT 
    s.student_id,
    TRIM(s.name) AS student_name,
    SUM(g.marks_obtained) AS total_marks,
    RANK() OVER (ORDER BY SUM(g.marks_obtained) DESC) AS rank_position
FROM Students s
JOIN Grades g ON s.student_id = g.student_id
GROUP BY s.student_id, s.name;

-- +------------+--------------+-------------+---------------+
-- | student_id | student_name | total_marks | rank_position |
-- +------------+--------------+-------------+---------------+
-- |          5 | Kiran Mehta  |      183.00 |             1 |
-- |          1 | Aarav Shah   |      170.00 |             2 |
-- |          2 | Diya Patel   |      145.00 |             3 |
-- |          3 | Rohan Verma  |      117.00 |             4 |
-- |         10 | Anjali Singh |       82.00 |             5 |
-- |          8 | Meera Joshi  |       70.00 |             6 |
-- |          6 | Pooja Sharma |       55.00 |             7 |
-- |          9 | Vivek Rao    |       40.00 |             8 |
-- +------------+--------------+-------------+---------------+


--  Show the cumulative attendance percentage per course.

SELECT 
    course_id,
    attendance_date,
    ROUND(
        SUM(status='Present') OVER (PARTITION BY course_id ORDER BY attendance_date)
        * 100.0 /
        COUNT(*) OVER (PARTITION BY course_id ORDER BY attendance_date),
    2) AS cumulative_attendance_pct
FROM Attendance;

-- +-----------+-----------------+---------------------------+
-- | course_id | attendance_date | cumulative_attendance_pct |
-- +-----------+-----------------+---------------------------+
-- |         1 | 2024-01-10      |                    100.00 |
-- |         1 | 2024-01-10      |                    100.00 |
-- |         1 | 2024-01-10      |                    100.00 |
-- |         1 | 2024-01-10      |                    100.00 |
-- |         1 | 2024-01-17      |                     87.50 |
-- |         1 | 2024-01-17      |                     87.50 |
-- |         1 | 2024-01-17      |                     87.50 |
-- |         1 | 2024-01-17      |                     87.50 |
-- |         1 | 2024-02-07      |                     75.00 |
-- |         1 | 2024-02-07      |                     75.00 |
-- |         1 | 2024-02-07      |                     75.00 |
-- |         1 | 2024-02-07      |                     75.00 |
-- |         1 | 2024-02-14      |                     68.75 |
-- |         1 | 2024-02-14      |                     68.75 |
-- |         1 | 2024-02-14      |                     68.75 |
-- |         1 | 2024-02-14      |                     68.75 |
-- |         1 | 2024-03-06      |                     70.00 |
-- |         1 | 2024-03-06      |                     70.00 |
-- |         1 | 2024-03-06      |                     70.00 |
-- |         1 | 2024-03-06      |                     70.00 |
-- |         1 | 2024-03-13      |                     70.83 |
-- |         1 | 2024-03-13      |                     70.83 |
-- |         1 | 2024-03-13      |                     70.83 |
-- |         1 | 2024-03-13      |                     70.83 |
-- |         3 | 2024-01-11      |                    100.00 |
-- |         3 | 2024-01-18      |                     50.00 |
-- |         3 | 2024-02-08      |                     33.33 |
-- |         3 | 2024-02-15      |                     25.00 |
-- |         3 | 2024-03-07      |                     20.00 |
-- |         3 | 2024-03-14      |                     16.67 |
-- +-----------+-----------------+---------------------------+


--  Display the running total of students enrolled per month.

SELECT 
    DATE_FORMAT(enrollment_date, '%Y-%m') AS month,
    COUNT(*) AS students_in_month,
    SUM(COUNT(*)) OVER (ORDER BY DATE_FORMAT(enrollment_date, '%Y-%m')) AS running_total
FROM Enrollments
GROUP BY month;

-- +---------+-------------------+---------------+
-- | month   | students_in_month | running_total |
-- +---------+-------------------+---------------+
-- | 2021-07 |                 4 |             4 |
-- | 2022-07 |                 7 |            11 |
-- | 2023-07 |                 3 |            14 |
-- | 2026-04 |                 1 |            15 |
-- +---------+-------------------+---------------+


-- ====================================================================================================================================================


-- ============================================================
-- 12. Apply SQL CASE Expressions (Very High Weightage)
-- ============================================================




-- . Assign student performance levels:
--     "Excellent" ifmarks_obtained > 90.
--     "Good" if marks_obtained BETWEEN 75 AND 90.
--     "Needs Improvement" otherwise.

SELECT 
    TRIM(s.name) AS student_name,
    c.course_name,
    g.marks_obtained,
    CASE 
        WHEN g.marks_obtained > 90 THEN 'Excellent'
        WHEN g.marks_obtained BETWEEN 75 AND 90 THEN 'Good'
        ELSE 'Needs Improvement'
    END AS performance_level
FROM Students s
JOIN Grades g ON s.student_id = g.student_id
JOIN Courses c ON g.course_id = c.course_id;


-- +--------------+---------------------+----------------+-------------------+
-- | student_name | course_name         | marks_obtained | performance_level |
-- +--------------+---------------------+----------------+-------------------+
-- | Aarav Shah   | Database Management |          92.00 | Excellent         |
-- | Aarav Shah   | Data Structures     |          78.00 | Good              |
-- | Diya Patel   | Database Management |          85.00 | Good              |
-- | Diya Patel   | Data Structures     |          60.00 | Needs Improvement |
-- | Rohan Verma  | Linear Algebra      |          45.00 | Needs Improvement |
-- | Rohan Verma  | Data Structures     |          72.00 | Needs Improvement |
-- | Kiran Mehta  | Database Management |          95.00 | Excellent         |
-- | Kiran Mehta  | Data Structures     |          88.00 | Good              |
-- | Pooja Sharma | Business Analytics  |          55.00 | Needs Improvement |
-- | Meera Joshi  | Database Management |          70.00 | Needs Improvement |
-- | Vivek Rao    | Quantum Physics     |          40.00 | Needs Improvement |
-- | Anjali Singh | Business Analytics  |          82.00 | Good              |
-- +--------------+---------------------+----------------+-------------------+



-- Categorize attendance records:
--     "Regular" for attendance above 80%.
--     "Irregular" for attendance between 50% and 80%.
--     "Defaulter" otherwise.

SELECT 
    TRIM(s.name) AS student_name,
    ROUND(SUM(a.status='Present') * 100.0 / COUNT(*), 2) AS attendance_pct,
    CASE 
        WHEN (SUM(a.status='Present') * 100.0 / COUNT(*)) > 80 THEN 'Regular'
        WHEN (SUM(a.status='Present') * 100.0 / COUNT(*)) BETWEEN 50 AND 80 THEN 'Irregular'
        ELSE 'Defaulter'
    END AS attendance_category
FROM Students s
JOIN Attendance a ON s.student_id = a.student_id
GROUP BY s.student_id, s.name;

-- +--------------+----------------+---------------------+
-- | student_name | attendance_pct | attendance_category |
-- +--------------+----------------+---------------------+
-- | Aarav Shah   |          83.33 | Regular             |
-- | Diya Patel   |          33.33 | Defaulter           |
-- | Rohan Verma  |          16.67 | Defaulter           |
-- | Kiran Mehta  |          83.33 | Regular             |
-- | Meera Joshi  |          83.33 | Regular             |
-- +--------------+----------------+---------------------+


-- ====================================================================================================================================================
-- ====================================================================================================================================================


--                                                                Instructions:

-- # 🎓 Student Performance & Attendance Tracker

-- ## 📌 Project Overview

-- This project is a Student Performance & Attendance Tracker System built using **MySQL 8.0**.
-- It helps manage students, faculty, courses, attendance, and grades efficiently.

-- ---

-- ## 🗂️ Database Schema

-- ### Tables:

-- 1. **Departments**

--    * department_id (PK)
--    * department_name

-- 2. **Students**

--    * student_id (PK)
--    * name, dob, gender
--    * email, phone_number
--    * address, admission_date
--    * department_id (FK)

-- 3. **Faculty**

--    * faculty_id (PK)
--    * name, email, phone_number
--    * experience_yrs
--    * department_id (FK)

-- 4. **Courses**

--    * course_id (PK)
--    * course_name
--    * faculty_id (FK)

-- 5. **Enrollments**

--    * enrollment_id (PK)
--    * student_id (FK)
--    * course_id (FK)
--    * UNIQUE(student_id, course_id)

-- 6. **Attendance**

--    * attendance_id (PK)
--    * student_id (FK)
--    * course_id (FK)
--    * attendance_date
--    * status (Present/Absent/Late)

-- 7. **Grades**

--    * grade_id (PK)
--    * student_id (FK)
--    * course_id (FK)
--    * marks_obtained
--    * grade

-- ---

-- ## ⚙️ Features Implemented

-- ### ✅ CRUD Operations

-- * Insert, Update, Delete, Read student data

-- ### ✅ SQL Clauses

-- * WHERE, HAVING, LIMIT usage

-- ### ✅ Operators

-- * AND, OR, NOT filtering

-- ### ✅ Joins

-- * INNER JOIN
-- * LEFT JOIN
-- * RIGHT JOIN
-- * FULL OUTER JOIN (via UNION)

-- ### ✅ Aggregate Functions

-- * SUM, AVG, COUNT, MAX, MIN

-- ### ✅ Subqueries

-- * Average marks comparison
-- * Faculty experience filtering

-- ### ✅ Date Functions

-- * MONTH(), DATE_FORMAT(), TIMESTAMPDIFF()

-- ### ✅ String Functions

-- * UPPER(), TRIM(), IFNULL()

-- ### ✅ Window Functions

-- * RANK()
-- * Running totals
-- * Cumulative calculations

-- ### ✅ CASE Expressions

-- * Performance categorization
-- * Attendance classification

-- ---

-- ## 📊 Sample Insights

-- * Students with low attendance identified
-- * Top performing students ranked
-- * Faculty workload tracked
-- * Monthly enrollment trends analyzed

-- ---

-- ## 🚀 How to Run

-- 1. Open MySQL Workbench / CLI
-- 2. Run:

--    ```sql
--    SOURCE student_tracker.sql;
--    ```
-- 3. Execute queries section-wise

-- ---

-- ## 📌 Author

-- * Practical Exam Submission
-- * Student Performance System

-- ---

-- ## ⭐ Notes

-- * Designed for learning SQL concepts
-- * Covers beginner to advanced queries
-- * Fully compatible with MySQL 8+



-- ====================================================================================================================================================
-- ====================================================================================================================================================
