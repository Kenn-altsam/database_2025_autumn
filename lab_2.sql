-- lab_2

-- 1
Create DATABASE lab_2;


-- 2
CREATE TABLE employees(
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(30),
    last_name VARCHAR(30),
    department_id INT,
    salary INT
);


-- 3
INSERT INTO employees(first_name, last_name, department_id, salary)
VALUES(
       'Kenzhe', 'Altynbek', 2, 990000
);

-- 4
INSERT INTO employees(first_name, last_name)
VALUES(
    'John', 'Kennedy'
);

--5
INSERT INTO employees(first_name, last_name, department_id, salary)
VALUES(
    'Nurlan', 'Arman', NULL, 150000
);

--6
INSERT INTO employees(first_name, last_name, department_id, salary)
VALUES
    ('John', 'Smith', 1, 40000),
    ('Emily', 'Johnson', 2, 350000),
    ('Michael', 'Brown', 1, 7000),
    ('Sarah', 'Davis', 3, 90000),
    ('David', 'Miller', 2, 80000);


--7
ALTER TABLE employees
ALTER COLUMN first_name SET DEFAULT 'John';

--8
INSERT INTO employees(last_name, department_id, salary)
VALUES (
    'Roger', 1, 100000
);

--9
ALTER TABLE employees
ALTER COLUMN last_name SET DEFAULT 'Federer';

ALTER TABLE employees
ALTER COLUMN department_id SET DEFAULT 1;

ALTER TABLE employees
ALTER COLUMN salary SET DEFAULT 100000;

INSERT INTO employees DEFAULT VALUES;

--10

CREATE TABLE employees_archive(
    LIKE employees INCLUDING ALL
);

--11
INSERT INTO employees_archive (SELECT * FROM employees);

--12
UPDATE employees SET department_id = 1 WHERE department_id IS NULL;

--13
UPDATE employees SET salary = salary * 1.15
RETURNING first_name, last_name, salary AS "Updated salary";

--14
DELETE FROM employees_archive WHERE salary < 50000;

--15
DELETE FROM employees_archive employee1
USING employees employee2
WHERE employee1.employee_id = employee2.employee_id
RETURNING employee1.*;

--16
DELETE FROM employees
RETURNING employees.*;



