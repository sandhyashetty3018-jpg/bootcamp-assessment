CREATE TABLE Employee (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    department VARCHAR(50),
    salary DECIMAL(10,2)
);



INSERT INTO Employee
(employee_id, employee_name, department, salary)
VALUES
(101, 'Ravi', 'IT', 60000),
(102, 'Priya', 'HR', 45000),
(103, 'Anil', 'Finance', 55000),
(104, 'Sneha', 'IT', 70000),
(105, 'Rahul', 'Sales', 50000),
(106, 'Kavya', 'HR', 65000),
(107, 'Arjun', 'Finance', 48000),
(108, 'Neha', 'Sales', 75000),
(109, 'Vikram', 'IT', 52000),
(110, 'Pooja', 'HR', 40000);


CREATE TABLE Department (
    department VARCHAR(50) PRIMARY KEY
);


INSERT INTO Department (department)
VALUES
('IT'),
('HR'),
('Finance'),
('Sales');


ALTER TABLE Employee
ADD CONSTRAINT fk_department
FOREIGN KEY (department)
REFERENCES Department(department);

SELECT * FROM Employee;
SELECT DISTINCT department FROM Employee;
SELECT * FROM Employee WHERE salary > 50000;
SELECT * FROM Employee WHERE department = 'IT';
SELECT * FROM Employee WHERE salary BETWEEN 50000 AND 70000;
SELECT * FROM Employee WHERE department IN ('IT', 'HR');
SELECT * FROM Employee ORDER BY salary DESC;
SELECT * FROM Employee WHERE department = 'IT' AND salary > 50000;
SELECT * FROM Employee WHERE department = 'IT' OR department = 'HR';
SELECT * FROM Employee WHERE NOT department = 'IT';