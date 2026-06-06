CREATE TABLE employees
(
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    department VARCHAR(50),
    salary NUMERIC(10,2),
    bonus NUMERIC(10,2) DEFAULT 0,
    status TEXT
);

INSERT INTO employees(name, department, salary)
VALUES
    ('Nguyen Van A', 'HR', 4000),
    ('Tran Thi B', 'IT', 6000),
    ('Le Van C', 'Finance', 10500),
    ('Pham Thi D', 'IT', 8000),
    ('Do Van E', 'HR', 12000);

-- PROCEDURE

CREATE OR REPLACE PROCEDURE calculate_bonus(
    IN p_emp_id INT,
    IN p_percent NUMERIC,
    INOUT p_bonus NUMERIC
)
LANGUAGE plpgsql
AS
$$
DECLARE
v_salary NUMERIC(10,2);
BEGIN

-- Lấy lương nhân viên
SELECT salary
INTO v_salary
FROM employees
WHERE id = p_emp_id;

-- Nếu không tìm thấy nhân viên
IF v_salary IS NULL THEN
        RAISE EXCEPTION 'Employee not found';
END IF;

-- Nếu phần trăm thưởng <= 0 thì bonus = 0
    IF p_percent <= 0 THEN
        p_bonus := 0;
ELSE
        p_bonus := v_salary * p_percent / 100;
END IF;

-- Cập nhật bonus vào bảng
UPDATE employees
SET bonus = p_bonus
WHERE id = p_emp_id;

END;
$$;

-- KIỂM TRA DỮ LIỆU BAN ĐẦU

SELECT
    id,
    name,
    department,
    salary,
    bonus
FROM employees;

-- TEST PROCEDURE

CALL calculate_bonus(3, 10, NULL);

-- Test trường hợp phần trăm thưởng <= 0
CALL calculate_bonus(2, 0, NULL);

-- KIỂM TRA KẾT QUẢ

SELECT
    id,
    name,
    department,
    salary,
    bonus
FROM employees;