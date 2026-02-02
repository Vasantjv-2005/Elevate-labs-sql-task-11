# MySQL Internship task by task update

This repository contains all SQL practice tasks completed during internship training using MySQL Workbench.

--------------------------------------------------

## Database Used
intern_training_db

--------------------------------------------------

## Tables Created

1. students_v2  
2. departments  
3. employees_fk  

--------------------------------------------------

## Task Summary

### Task 2 – Table Design & Constraints
- Created students_v2 table
- Used PRIMARY KEY, NOT NULL, UNIQUE
- Added DOB, age, mobile
- Practiced ALTER, RENAME, DROP
- Tested invalid inserts
- Understood importance of constraints

--------------------------------------------------

### Task 3 – Filtering
- WHERE, AND, OR
- LIKE searches
- IN, BETWEEN
- IS NULL
- Aliases
- Email search examples

--------------------------------------------------

### Task 4 – Sorting & Pagination
- ORDER BY ASC/DESC
- Multiple column sorting
- LIMIT and OFFSET
- Leaderboard queries
- Pagination practice

--------------------------------------------------

### Task 5 – Aggregates
- COUNT, SUM, AVG, MIN, MAX
- GROUP BY age
- HAVING filters
- WHERE vs HAVING
- NULL handling in aggregates

--------------------------------------------------

### Task 6 – CRUD Operations
- Created employees table
- Bulk inserts
- Conditional UPDATE
- Safe DELETE
- Transactions using ROLLBACK
- Before/after validations

--------------------------------------------------

### Task 7 – Foreign Keys
- departments and employees_fk tables
- PRIMARY + FOREIGN KEY
- ON DELETE CASCADE
- Tested invalid FK inserts
- Real-world company mapping

--------------------------------------------------

### Task 8 – JOINS
- INNER JOIN
- LEFT JOIN
- RIGHT JOIN
- FULL JOIN simulation using UNION
- Compared outputs
- Used aliases for readability

--------------------------------------------------

### Task 9 – Subqueries
- Salary greater than average
- Subqueries in WHERE, FROM, SELECT
- JOIN vs Subquery comparison
- Correlated subqueries
- Debugged syntax issues

--------------------------------------------------

### Task 10 – Views
- Created employee_department_view
- Queried directly from view
- Filtered and sorted view data
- Tested insert limitation
- Dropped and recreated views
- Understood security and simplicity benefits

--------------------------------------------------

### Task 11 – Indexing & Performance
- Ran queries without index
- Created indexes on salary and department
- Created composite index
- Used EXPLAIN
- Compared execution behavior
- Learned clustered vs non-clustered
- Identified cases where indexes hurt
- Documented best practices

--------------------------------------------------

## Key Learnings

- Proper constraints maintain data integrity
- Indexes improve SELECT but slow INSERT/UPDATE
- Views simplify reporting
- Foreign keys enforce relationships
- Subqueries and joins solve different problems
- Safe update mode protects data
- Composite indexes improve multi-column searches

--------------------------------------------------

## Tools Used

- MySQL Server 8.0
- MySQL Workbench

--------------------------------------------------

## Author

Intern SQL Practice Project  
Completed step-by-step with structured validation.
