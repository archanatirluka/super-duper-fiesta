# super-duper-fiesta

# Student & Fee Database Management System

A professional relational database project designed to streamline student registration, track course enrollments, and manage daily fee transactions.

## Database Overview
This project uses **MySQL** to eliminate manual school calculation errors and validate structured data profiles.

### Schema Architecture
The database consists of the following core tables:
* **Students**: `Student_ID` (PK), `Student_Name`, `Date_Of_Birth`, `Class_or_Programme`
* **Courses**: `Course_ID` (PK), `Course_Name`, `Department`
* **Enrolments**: `Enrolment_ID` (PK), `Student_ID` (FK), `Course_ID` (FK), `Enrolment_Status`
* **Finances**: `Transaction_ID` (PK), `Student_ID` (FK), `Amount`, `Payment_Method` (Cash, Card, UPI)

## Repository Structure
* `/schema`: Holds table definitions, constraints, and relationships.
* `/data`: Includes mock seed records for testing.
* `/queries`: Divided into modular files starting from basic selection filters to advanced subqueries.

## How to Run This Project
1. Copy the contents of `schema/setup.sql` and execute it in your SQL Workbench.
2. Load the sample records by executing `data/seed.sql`.
3. Open any script in the `/queries` folder to run analytical reports.
