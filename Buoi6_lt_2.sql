CREATE DATABASE Buoi6_lt_2;

CREATE SCHEMA session6;

CREATE TABLE employee
(
    id         SERIAL PRIMARY KEY,
    full_name  VARCHAR(100),
    department VARCHAR(50),
    salary     NUMERIC(10, 2),
    hire_date  DATE
);

-- 1.Thêm 6 nhân viên mới
INSERT INTO employee (full_name, department, salary, hire_date)
VALUES ('Nguyen Van An', 'IT', 12000000, '2023-02-15'),
       ('Tran Thi Binh', 'HR', 8500000, '2022-10-20'),
       ('Le Hoang Anh', 'IT', 15000000, '2023-08-10'),
       ('Pham Tuan Kiet', 'Marketing', 7000000, '2024-01-05'),
       ('Do Thi An', 'Sales', 5500000, '2023-06-25'),
       ('Vu Minh Quan', 'IT', 9500000, '2022-12-12');
-- 2.Cập nhật mức lương tăng 10% cho nhân viên thuộc phòng IT
UPDATE employee
SET salary = salary * 1.1
WHERE department ILIKE 'it';
-- SELECT * FROM employee;
-- 3.Xóa nhân viên có mức lương dưới 6,000,000
    DELETE FROM employee
    WHERE salary<6000000;
-- 4.Liệt kê các nhân viên có tên chứa chữ “An” (không phân biệt hoa thường)
    SELECT e.full_name,e.department,e.salary,e.hire_date FROM employee e
    WHERE e.full_name ILIKE '%An%';
-- 5.Hiển thị các nhân viên có ngày vào làm việc trong khoảng từ '2023-01-01' đến '2023-12-31'
SELECT e.full_name,e.department,e.salary,e.hire_date FROM employee e
WHERE e.hire_date BETWEEN '2023-01-01' AND '2023-12-31' ;