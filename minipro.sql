CREATE DATABASE CompanyDB;
USE CompanyDB;

CREATE TABLE  Department (
	dept_id INT PRIMARY KEY AUTO_INCREMENT,
    dept_name varchar(100) not null,
    location varchar(100)
);

create table Employee (
	emp_id int primary key auto_increment,
    emp_name varchar(100) not null,
    gender int default 1,
    birth_date date,
    salary decimal(10,2),
    dept_id int,
    foreign key (dept_id) references Department(dept_id)
);

create table Project (
	project_id int primary key auto_increment,
    project_name varchar(150) not null,
    emp_id int,
    start_date date default current_date,
    end_date date,
    foreign key (emp_id) references Employee(emp_id)
);

alter table Employee
add column email  varchar(100) unique;

alter table Project change project_name project varchar(200);

insert into  Department (dept_id, dept_name, location)
value
(1, 'IT', 'Ha Noi'),
(2, 'HR', 'HCM'),
(3, 'Marketing', 'Da Nang');

insert into Employee (emp_id, emp_name, gender, birth_date, salary, dept_id, email)
value
(1,'Nguyen Van A', '1', '1990-01-15', '1500.00', '1', 'a@gmail.com '),
(2, 'Tran Thi B', 0, '1995-05-20', 1200, 1, 'b@gmail.com'),
(3, 'Le Minh C', 1, '1988-10-10', 2000, 2, 'c@gmail.com' ),
(4, 'Pham Thi D', 0, '1992-12-05', 1800, 3, 'd@gmail.com' );

insert into  Project (project_id, project_name, emp_id, start_date, end_date)
value
(101, 'Website Redesign', 1, '2024-01-01', '2024-06-01'),
(102, 'Recruitment System', 3, 2024-02-01, 2024-08-01),
(103, 'Marketing Campaign', 4, '2024-03-01', NULL);

UPDATE Employee SET salary  = 200
where dept_id = 1;

ALTER TABLE Project DROP COLUMN start_date




