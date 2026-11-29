create database Employee;

use employee;

create table Departments (
department_id int,
department_name varchar(100)
);

create table Location (
location_id int,
location varchar(30)
);

create table Employees (
employee_id int,
employee_name varchar(50),
gender enum('M','F'),
age int,
hire_date date,
designation varchar(100),
department_id int,
location_id int,
salary decimal(10,2)
);

alter table employees
add email varchar(100);

alter table employees
modify designation varchar(150);

alter table employees
drop column age;

alter table employees
rename column hire_date to date_of_joining;

rename table Departments
to Departments_info;

rename table Location
to Locations;

truncate table employees;

select * from employees;

drop table employees;

drop database employee;

create database Employee;

use Employee;

create table Departments (
department_id int primary key,
department_name varchar(100) not null unique
);

create table Location (
location_id int auto_increment primary key,
location varchar(30) not null unique
);

create table Employees (
employee_id int primary key,
employee_name varchar(50) not null,
gender enum('M','F'),
age int check (age >=18),
hire_date date default (current_date()),
designation varchar(100),
department_id int,
location_id int,
salary decimal(10,2),

foreign key (department_id)
references Departments(department_id),

foreign key (location_id)
references Location(location_id)
);

insert into Departments
(department_id, department_name)
values
(1,'IT');

insert into Location (location)
values ('Kochi');

select * from Location;

insert into Employees (
employee_id,
    employee_name,
    gender,
    age,
    designation,
    department_id,
    location_id,
    salary
    )
    values (
    101,
    'Franky',
    'M',
    24,
    'Data Analyst',
    1,
    1,
    35000.00
    );
    
select * from Employees;
    

