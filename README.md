# 🎓 Student Performance & Attendance Tracker

## 📌 Project Overview
This project is a **Student Performance & Attendance Tracker System** built using **MySQL 8.0**.  
It is designed to manage and analyze student data including attendance, grades, courses, and faculty information.

The system demonstrates real-world database design along with advanced SQL concepts.

---

## 🗂️ Database Schema

### 📚 Tables Included:

1. **Departments**
   - department_id (Primary Key)
   - department_name

2. **Students**
   - student_id (Primary Key)
   - name, dob, gender
   - email, phone_number
   - address, admission_date
   - department_id (Foreign Key)

3. **Faculty**
   - faculty_id (Primary Key)
   - name, email, phone_number
   - experience_yrs
   - department_id (Foreign Key)

4. **Courses**
   - course_id (Primary Key)
   - course_name
   - faculty_id (Foreign Key)

5. **Enrollments**
   - enrollment_id (Primary Key)
   - student_id (Foreign Key)
   - course_id (Foreign Key)
   - UNIQUE(student_id, course_id)

6. **Attendance**
   - attendance_id (Primary Key)
   - student_id (Foreign Key)
   - course_id (Foreign Key)
   - attendance_date
   - status (Present / Absent / Late)

7. **Grades**
   - grade_id (Primary Key)
   - student_id (Foreign Key)
   - course_id (Foreign Key)
   - marks_obtained
   - grade

---

## ⚙️ Features Implemented

### ✅ CRUD Operations
- Insert, Update, Delete, Read operations

### ✅ SQL Clauses
- WHERE, HAVING, LIMIT

### ✅ Operators
- AND, OR, NOT

### ✅ Joins
- INNER JOIN  
- LEFT JOIN  
- RIGHT JOIN  
- FULL OUTER JOIN (using UNION)

### ✅ Aggregate Functions
- SUM, AVG, COUNT, MAX, MIN

### ✅ Subqueries
- Average comparison  
- Filtering based on conditions

### ✅ Date Functions
- MONTH(), DATE_FORMAT(), TIMESTAMPDIFF()

### ✅ String Functions
- UPPER(), TRIM(), IFNULL()

### ✅ Window Functions
- RANK()  
- Running Total  
- Cumulative Calculations

### ✅ CASE Expressions
- Student performance classification  
- Attendance categorization  

---

## 📊 Key Insights

- Identify students with low attendance  
- Rank top-performing students  
- Analyze course-wise performance  
- Track enrollment trends over time  
- Categorize students based on performance  

---

## 🚀 How to Run the Project

1. Open **MySQL Workbench** or Command Line
2. Import the SQL file:
   ```sql
   SOURCE student_tracker.sql;
