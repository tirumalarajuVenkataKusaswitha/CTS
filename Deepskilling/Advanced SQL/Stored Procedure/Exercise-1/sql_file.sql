drop database if exists employeemanagementsystem;

create database employeemanagementsystem;

use employeemanagementsystem;

-- create departments table

create table departments
(
    departmentid int primary key,
    departmentname varchar(100)
);

-- create employees table

create table employees
(
    employeeid int auto_increment primary key,
    firstname varchar(50),
    lastname varchar(50),
    departmentid int,
    salary decimal(10,2),
    joindate date,
    foreign key (departmentid)
    references departments(departmentid)
);

-- insert sample data into departments

insert into departments
values
(1,'hr'),
(2,'finance'),
(3,'it'),
(4,'marketing');

-- insert sample data into employees

insert into employees
(employeeid, firstname, lastname, departmentid, salary, joindate)
values
(1,'john','doe',1,5000.00,'2020-01-15'),
(2,'jane','smith',2,6000.00,'2019-03-22'),
(3,'michael','johnson',3,7000.00,'2018-07-30'),
(4,'emily','davis',4,5500.00,'2021-11-05');

-- display tables

select * from departments;

select * from employees;

-- ============================================
-- stored procedure to get employees by department
-- ============================================

delimiter $$

create procedure sp_getemployeesbydepartment
(
    in p_departmentid int
)
begin

    select
        employeeid,
        firstname,
        lastname,
        departmentid,
        salary,
        joindate
    from employees
    where departmentid = p_departmentid;

end $$

delimiter ;

-- call procedure

call sp_getemployeesbydepartment(3);

-- ============================================
-- stored procedure to insert employee
-- ============================================

delimiter $$

create procedure sp_insertemployee
(
    in p_firstname varchar(50),
    in p_lastname varchar(50),
    in p_departmentid int,
    in p_salary decimal(10,2),
    in p_joindate date
)
begin

    insert into employees
    (
        firstname,
        lastname,
        departmentid,
        salary,
        joindate
    )
    values
    (
        p_firstname,
        p_lastname,
        p_departmentid,
        p_salary,
        p_joindate
    );

end $$

delimiter ;

-- call insert procedure

call sp_insertemployee
(
    'robert',
    'wilson',
    3,
    6500.00,
    '2024-02-15'
);

-- display updated employee table

select * from employees;