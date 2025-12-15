-- Create Employee table
CREATE TABLE Employee (
    id INT PRIMARY KEY,
    Name VARCHAR(50),
    Department VARCHAR(30),
    Leave INT
);

-- Create Exam table
CREATE TABLE Exam (
    id INT PRIMARY KEY,
    Employee_id INT,
    exam_status VARCHAR(10)
);

-- Insert sample data into Employee table
INSERT INTO Employee (id, Name, Department, Leave) VALUES
(1, 'Raju', 'Sales', 1),
(2, 'Sangeetha', 'Sales', 3),
(3, 'Vinay', 'Operations', 8),
(4, 'Abey', 'Packing', 2),
(5, 'Thomas', 'Packing', 1),
(6, 'Muneer', 'Operations', 7),
(7, 'Aparna', 'Sales', 3),
(8, 'Abid', 'Operations', 9),
(9, 'Fathima', 'Sales', 11),
(10, 'Varghese', 'Operations', 14);

-- Insert sample data into Exam table
INSERT INTO Exam (id, Employee_id, exam_status) VALUES
(1, 2, 'Pass'),
(2, 5, 'Fail'),
(3, 3, 'Fail'),
(4, 8, 'Pass'),
(5, 3, 'Pass'),
(6, 1, 'Pass'),
(7, 6, 'Fail'),
(8, 9, 'Pass'),
(9, 10, 'Pass');

-- 1. Employees who took more than 5 leaves and are in sales department
SELECT Name
FROM Employee
WHERE Department = 'Sales' AND Leave > 5;

-- 2. Number of employees working in operations department
SELECT COUNT(*) AS NumberOfEmployees
FROM Employee
WHERE Department = 'Operations';

-- 3. Count of employees working in each department
SELECT Department, COUNT(*) AS Count
FROM Employee
GROUP BY Department;

-- 4. Departments where all employees altogether took more than 10 leaves
SELECT Department
FROM Employee
GROUP BY Department
HAVING SUM(Leave) > 10;

-- 5. List all employee names who have passed the exam
SELECT Name
FROM Employee
WHERE id IN (
    SELECT Employee_id
    FROM Exam
    WHERE LOWER(exam_status) = 'pass'
);

SELECT Employee.Name
FROM Employee
JOIN Exam
ON Employee.id = Exam.Employee_id
WHERE LOWER(Exam.exam_status) = 'pass';

-- 6. List all employee names who have not attended the exam
SELECT Name
FROM Employee
WHERE id NOT IN (
    SELECT Employee_id FROM Exam
);

 SELECT Employee.Name
 FROM Employee
 LEFT JOIN Exam
 ON Employee.id = Exam.Employee_id
 WHERE Exam.Employee_id IS NULL;
