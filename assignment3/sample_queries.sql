CREATE TABLE employees (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    salary DECIMAL(10,2)
);

ALTER TABLE employees ADD COLUMN department VARCHAR(50);

DROP TABLE old_data;

TRUNCATE TABLE temp_logs;


SELECT * FROM employees WHERE salary > 50000;

INSERT INTO employees (id, name, salary) VALUES (1, 'John Doe', 60000);

UPDATE employees SET salary = 65000 WHERE id = 1;

DELETE FROM employees WHERE id = 5;

SELECT name, department FROM employees ORDER BY name;

INSERT INTO departments (dept_id, dept_name) VALUES (10, 'IT');

CREATE INDEX idx_salary ON employees(salary);

UPDATE employees SET department = 'HR' WHERE department IS NULL;
