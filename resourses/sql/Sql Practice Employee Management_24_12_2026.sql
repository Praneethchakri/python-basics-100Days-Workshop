select * from deportments;
select * from employee;


select employee_name as EMPLOYEE_FULL_NAME, salary  from employee where salary> 100000;
select employee_name as EMPLOYEE_FULL_NAME from employee;

select employee_name, salary as Monthly_Salary ,salary*12 as GROSS_Annual_Salary from employee;

select employee_name,salary/100*15 as IncrementSalary, salary as ActualSalary,(salary/100*15)*12 as AnnualIncrementSalary from employee;
select avg(salary) from employee;
select employee_name ,salary from employee where salary < (select avg(salary) from employee);


select * from employee where deportment_id=10 and salary >90000;

select * from employee where deportment_id=10 or deportment_id =20;

select * from employee where salary between 85000 and 95000;

select * from employee where salary < (70000) or salary > (97000) order by salary desc;

select distinct(deportment_id) from employee;
select distinct(salary) from employee;

select * from employee order by salary desc;
select * from employee order by salary asc;
select * from employee order by deportment_id asc , salary desc ;


select * from employee where deportment_id not in (10,30);

select * from employee where employee_name like 'A%' and employee_name like '%n';

select * from employee where employee_name like '%r%';

select * from employee where employee_name like '_a%';

select * from employee where manager_id is null;

select * from employee where deportment_id is null;

select * from employee where deportment_id is not null and manager_id is not null;

select * from employee where deportment_id is null or manager_id is null;

--using fetch first identifying the highest salary;
select * from employee order by salary asc nulls last fetch first 3 row only;
--pagination offsetting fist 4 rows and fetching remaing 4 rows from next page
select * from employee order by employee_id offset 4 rows fetch next 4 rows only;

select * from employee order by salary desc offset 2 rows fetch next 1 row only;


