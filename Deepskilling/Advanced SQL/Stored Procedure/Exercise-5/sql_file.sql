-- ============================================
-- exercise 5 : return data from a stored procedure
-- ============================================

drop database if exists employeemanagementsystem;

create database employeemanagementsystem;

use employeemanagementsystem;

-- ============================================
-- create departments table
-- ============================================

create table departments
(
    departmentid int primary key,
    departmentname varchar(100)
);

-- ============================================
-- create employees table
-- ============================================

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

-- ============================================
-- insert sample data into departments
-- ============================================

insert into departments
values
(1,'hr'),
(2,'finance'),
(3,'it'),
(4,'marketing');

-- ============================================
-- insert sample data into employees
-- ============================================

insert into employees
(employeeid, firstname, lastname, departmentid, salary, joindate)
values
(1,'john','doe',1,5000.00,'2020-01-15'),
(2,'jane','smith',2,6000.00,'2019-03-22'),
(3,'michael','johnson',3,7000.00,'2018-07-30'),
(4,'emily','davis',4,5500.00,'2021-11-05'),
(5,'robert','wilson',3,6500.00,'2024-02-15');

-- ============================================
-- display data
-- ============================================

select * from departments;

select * from employees;

-- ============================================
-- create stored procedure to count employees
-- ============================================

delimiter $$

create procedure sp_getemployeecount
(
    in p_departmentid int
)
begin

    select
        departmentid,
        count(*) as totalemployees
    from employees
    where departmentid = p_departmentid
    group by departmentid;

end $$

delimiter ;

-- ============================================
-- execute stored procedure
-- ============================================

call sp_getemployeecount(1);

call sp_getemployeecount(2);

call sp_getemployeecount(3);

call sp_getemployeecount(4);

-- ============================================
-- verify employee table
-- ============================================

select * from employees;