--1
create database lab_2;

create table employees(
    employee_id SERIAL PRIMARY KEY,
    first_name varchar(30),
    last_name varchar(30),
    department_id int,
    salary int
);

INSERT INTO employees(first_name, last_name, department_id, salary)
VALUES (
       'Kenzhe', 'Altynbek', 2, 990000
);

INSERT INTO employees(first_name, last_name)
VALUES (
    'John', 'Kennedy'
);

ALTER TABLE employees ALTER COLUMN first_name SET DEFAULT 'JOHN';

CREATE table employees_archive (LIKE employees including all);

INSERT INTO employees_archive (SELECT * FROM employees);

UPDATE employees_archive SET department_id = 1 WHERE department_id ISNULL;

UPDATE employees_archive SET salary = salary * 1.5
RETURNING first_name, last_name, salary AS "Updated Salary";

DELETE FROM employees_archive WHERE salary < 50000;



INSERT INTO employees_archive(select  * from employees);

DELETE FROM employees_archive employee1
using employees employee2
where employee2.employee_id = employee1.employee_id
returning employee1.*;

delete from employees returning employees.*;