CREATE DATABASE Ass_Subqueries;
USE Ass_Subqueries;
CREATE TABLE employees (
emp_id INT PRIMARY KEY,
name VARCHAR(20),
department_id varchar(5),
salary NUMERIC(10,2)
);
SELECT * FROM employees;
INSERT INTO employees (emp_id, name, department_id, salary) VALUES
	(101, 'Abhishek', 'D01', 62000),
    (102, 'Shubham', 'D01', 58000),
    (103, 'Priya',  'D02', 67000),
    (104, 'Rohit', 'D02', 64000),
    (105, 'Neha', 'D03', 72000),
    (106, 'Aman', 'D03', 55000),
    (107, 'Ravi', 'D04', 60000),
    (108, 'Snaha', 'D04', 75000),
    (109, 'Kiran', 'D05', 70000),
    (110, 'Tanuja', 'D05', 65000);
SELECT * FROM employees;


CREATE TABLE Department (
department_id Varchar(5) Primary Key,
department_name Varchar(20), 
location Varchar(20));
SELECT * FROM Department;

INSERT INTO Department ( department_id, department_name, location) VALUES
	('D01', 'Sales', 'Mumbai'),
    ('D02', 'Marketing', 'Delhi'),
    ('D03', 'Finance', 'Pune'),
    ('D04', 'HR', 'Bengalur'),
    ('D05', 'IT', 'Hyderabad');
SELECT * FROM Department;

CREATE TABLE Sales( 
sales_id INT PRIMARY KEY,
emp_id int, 
sales_amount int,
sales_date DATE);

INSERT INTO Sales(sales_id, emp_id, sales_amount, sales_date) VALUES
(201, 101, 4500, '2025-01-05'),
(202, 102, 7800, '2025-01-10'),
(203, 103, 6700, '2025-01-14'),
(204, 104, 12000, '2025-01-20'),
(205, 105, 9800, '2025-02-02'),
(206, 106, 10500, '2025-02-05'),
(207, 107, 3200, '2025-02-09'),
(208, 108, 5100, '2025-02-15'),
(209, 109, 3900, '2025-02-20'),
(210, 110, 7200, '2025-03-01');

select * from sales;

/* Basic Level
Question 1: Retrieve the names of employees who earn more than the average salary of all employees.
Answer 1:
*/
SELECT * FROM employees
WHERE salary > (SELECT avg(salary) from employees);

/* Question 2: Find the employees who belong to the department with the highest average salary.
Answer 2 : */
SELECT * FROM employees;
Select * from employees
Where department_id = (
		SELECT department_id FROM employees
        GROUP BY department_id
        Order by AVG(salary) DESC
        Limit 1);


/* Question 3: List all employees who have made at least one sale.
Answer 3 : */
SELECT * FROM sales order by sales_amount desc;
SELECT * FROM employees
where emp_id in ( select emp_id from sales);
/* Question 4 : Find the employee with the highest sale amount.
Answer 4 : */
SELECT * FROM sales
Where emp_id =( Select emp_id from sales
	order by sales_amount DESC
    Limit 1);

 /* Question 5: Retrieve the names of employees whose salaries are higher than Shubham’s salary. 
Answer 5: */
SELECT * FROM employees 
Where salary > ( select salary From employees
Where name = 'Shubham');

/*                       Intermediate Level
Question 1 : Find employees who work in the same department as Abhishek.
Answer 1: */
select * from department;
SELECT e.*, d.department_name FROM employees e
Left join department d
ON e.department_id = d.department_id
WHERE d.department_id = ( select department_id from employees 
where name = 'Abhishek');

/*  Question 2: List departments that have at least one employee earning more than ₹60,000.
Answer 2: */
Select * from employees
Where salary > 60000;

/* Question 3 : Find the department name of the employee who made the highest sale.
Answer 3 : */

Select e.name, d.department_name from department d
Join employees e
ON d.department_id = e.department_id
Where e.emp_id = (Select emp_id from sales 
ORDER BY sales_amount DESC
LIMIT 1);

/* Question 4: Retrieve employees who have made sales greater than the average sale amount.
Answer 4: */
use ass_subqueries;
select * from sales;
select * from employees;
select e.* , s.sales_amount 
From employees e
Join sales s
ON e.emp_id = s.emp_id
Where sales_amount > (select avg(sales_amount) from sales);

/* Question 5 : Find the total sales made by employees who earn more than the average salary. 
 Answer 5 : */
  Select e.name, sum(s.sales_amount) AS total_sales
 From employees e
 Left Join sales s 
 ON e.emp_id = s.emp_id
 Where salary > ( Select avg(salary) From employees)
 group by e.name;
 
 /*                               Advanced Level
Question 1 : Find employees who have not made any sales.
Answer 1: */
Select * from employees 
Where emp_id not in ( Select emp_id From sales);

/* Queston 2 : List departments where the average salary is above ₹55,000.
Answer 2 : */
Select * from department;
Select d.department_name 
From department d
Join  employees e 
ON d.department_id = e.department_id
Group By d.department_name
Having AVG(e.salary) > 55000;

/*  Queston 3 : Retrieve department names where the total sales exceed ₹10,000.
Answer 3 : */

Select d.department_name, sum(s.sales_amount) AS total_sales From department d
join employees e 
ON d.department_id = e.department_id
Join sales s
ON e.emp_id = s.emp_id
group by	d.department_name
Having total_sales > 10000;

/* Queston 4 : Find the employee who has made the second-highest sale.
Answer 4 : */
Select e.*, s.sales_amount from employees e
join sales s 
ON e.emp_id = s.emp_id 
Where sales_amount = ( Select sales_amount From sales
Order by sales_amount Desc
Limit 1 offset 1);

/* Queston 5 : Retrieve the names of employees whose salary is greater than the highest sale amount recorded.
Answer 5 : */
Select e.* from employees e
join sales s
ON e.emp_id = s.emp_id
Where salary > (select Max(sales_amount) From sales);

