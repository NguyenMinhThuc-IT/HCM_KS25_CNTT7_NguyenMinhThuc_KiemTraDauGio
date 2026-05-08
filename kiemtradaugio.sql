create database Company_DB;
use Company_DB;

create table Department (
	dept_id INT PRIMARY KEY AUTO_INCREMENT,
    dept_name varchar(100) NOT NULL,
    location varchar(100) NOT NULL
);

create table Employee (
	emp_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_name varchar(100) NOT NULL,
    gender INT default 1,
    birth_date date,
    salary decimal,
    dept_id INT,
    
    foreign key (dept_id) references Department(dept_id) ON update cascade 
);

create table Project (
	project_id INT PRIMARY KEY AUTO_INCREMENT,
    project_name varchar(100),
    emp_id INT,
    
    foreign key (emp_id) references Employee(emp_id) on update cascade,
    
    start_date date default (CURRENT_DATE),
    end_date date
);

ALTER TABLE Employee ADD COLUMN email VARCHAR(100) UNIQUE;

ALTER TABLE Project MODIFY project_name VARCHAR(200);

ALTER TABLE Project
ADD CONSTRAINT chk_dates CHECK (end_date IS NULL OR end_date >= start_date);

INSERT INTO Department (dept_name, location) VALUES
('IT', 'Ha Noi'),
('HR', 'HCM'),
('Marketing', 'Da Nang');

select * from Department;

INSERT INTO Employee (emp_id, emp_name, gender, birth_date, salary, dept_id, email) VALUES
(1, 'Nguyen Van A', 1, '1990-01-15', 1500, 1, 'a@gmail.com'),
(2, 'Tran Thi B', 0, '1995-05-20', 1200, 1, 'b@gmail.com'),
(3, 'Le Minh C', 1, '1988-10-10', 2000, 2, 'c@gmail.com'),
(4, 'Pham Thi D', 0, '1992-12-05', 1800, 3, 'd@gmail.com');

select * from Employee;

INSERT INTO Project (project_id, project_name, emp_id, start_date, end_date) VALUES
(101, 'Website Redesign', 1, '2024-01-01', '2024-06-01'),
(102, 'Recruitment System', 3, '2024-02-01', '2024-08-01'),
(103, 'Marketing Campaign', 4, '2024-03-01', NULL);

select * from Project;

SET SQL_SAFE_UPDATES = 0;
UPDATE Employee
SET salary = salary + 200
WHERE dept_id = 1;
SET SQL_SAFE_UPDATES = 1;
SET SQL_SAFE_UPDATES = 0;
UPDATE Project
SET end_date = '2024-12-31'
WHERE end_date IS NULL;
SET SQL_SAFE_UPDATES = 1;



