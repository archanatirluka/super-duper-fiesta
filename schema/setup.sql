-- ============================================================================
-- Database Setup Script: Student & Fee Management System
-- Dialect: MySQL
-- ============================================================================

-- 1. Create and select the database
CREATE DATABASE IF NOT EXISTS school_management_db;
USE school_management_db;

-- Drop existing tables in reverse dependency order for clean re-runs
DROP TABLE IF EXISTS Fee_Transactions;
DROP TABLE IF EXISTS Enrolments;
DROP TABLE IF EXISTS Courses;
DROP TABLE IF EXISTS Students;

-- ============================================================================
-- 2. Table: Students
-- Stores core student profile and academic standing details
-- ============================================================================
CREATE TABLE Students (
    Student_ID INT AUTO_INCREMENT PRIMARY KEY,
    Full_Name VARCHAR(100) NOT NULL,
    Date_Of_Birth DATE NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Phone_Number VARCHAR(15),
    Class_Or_Programme VARCHAR(50) NOT NULL,
    Enrollment_Status ENUM('Active', 'Inactive', 'Graduated') DEFAULT 'Active',
    Created_At TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================================
-- 3. Table: Courses
-- Stores available academic subjects, departments, and credit values
-- ============================================================================
CREATE TABLE Courses (
    Course_ID INT AUTO_INCREMENT PRIMARY KEY,
    Course_Code VARCHAR(20) UNIQUE NOT NULL,
    Course_Name VARCHAR(100) NOT NULL,
    Department VARCHAR(50) NOT NULL,
    Credits INT NOT NULL CHECK (Credits > 0),
    Course_Fee DECIMAL(10, 2) NOT NULL DEFAULT 0.00
);

-- ============================================================================
-- 4. Table: Enrolments (Junction Table)
-- Resolves the many-to-many relationship between Students and Courses
-- ============================================================================
CREATE TABLE Enrolments (
    Enrolment_ID INT AUTO_INCREMENT PRIMARY KEY,
    Student_ID INT NOT NULL,
    Course_ID INT NOT NULL,
    Enrolment_Date DATE NOT NULL DEFAULT (CURRENT_DATE),
    Grade VARCHAR(5) DEFAULT NULL,
    Attendance_Percentage DECIMAL(5, 2) DEFAULT 0.00 CHECK (Attendance_Percentage BETWEEN 0 AND 100),
    
    -- Foreign Key Constraints
    CONSTRAINT fk_enrolment_student 
        FOREIGN KEY (Student_ID) REFERENCES Students(Student_ID) 
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_enrolment_course 
        FOREIGN KEY (Course_ID) REFERENCES Courses(Course_ID) 
        ON DELETE RESTRICT ON UPDATE CASCADE,
        
    -- Prevent duplicate enrolments in the same course
    UNIQUE KEY unique_student_course (Student_ID, Course_ID)
);

-- ============================================================================
-- 5. Table: Fee_Transactions
-- Tracks daily student fee payments across different payment modes
-- ============================================================================
CREATE TABLE Fee_Transactions (
    Transaction_ID INT AUTO_INCREMENT PRIMARY KEY,
    Student_ID INT NOT NULL,
    Amount_Paid DECIMAL(10, 2) NOT NULL CHECK (Amount_Paid > 0),
    Payment_Mode ENUM('Cash', 'Card', 'UPI', 'Bank Transfer') NOT NULL,
    Payment_Date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    Receipt_Number VARCHAR(50) UNIQUE NOT NULL,
    Remarks VARCHAR(255),
    
    -- Foreign Key Constraint
    CONSTRAINT fk_fee_student 
        FOREIGN KEY (Student_ID) REFERENCES Students(Student_ID) 
        ON DELETE RESTRICT ON UPDATE CASCADE
);
