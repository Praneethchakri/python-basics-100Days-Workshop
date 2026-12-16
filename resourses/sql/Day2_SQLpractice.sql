select * from Employee;
select * from deportments;

-- Employee Annual Salary
select employee_name,salary,salary*12 as annual_salary from employee;

Select * from employee;
select employee_name,salary from employee;

select employee_id,employee_name,deportment_id from employee;

select * from deportments where deportment_name <> 'IT';

select * from employee where deportment_id=10 and salary >=80000;

select * from employee where deportment_id =10 or deportment_id =20;
select * from employee where salary >80000 and salary <130000;

select * from employee where not deportment_id=10;

select * from employee where (deportment_id = 10 or deportment_id =20) and salary >80000;

select * from employee where hire_date > date '2020-01-01';


select * from employee where salary  between 80000 and 100000;

select * from employee where hire_date between date '2020-01-01' and date '2023-01-01';


select * from employee where deportment_id in (10,30,40);

select * from employee where salary in(80000,70000,100000);


select * from employee where employee_name like 'A%';
select * from employee where employee_name like '%a';

select * from employee where employee_name like '%a%';

select * from employee where employee_name like '_a%';
select * from deportments where deportment_name like '%ENGINEERING';


Select * from employee where manager_id is null;

select * from employee where manager_id is not null;

select * from employee where deportment_id is null;

select * from employee where salary is null;

select count(*) as Employee_without_manager from employee where manager_id is null;

select count(*) as Manager_without_employees from employee where manager_id is not null;

SELECT m.employee_id,
       m.employee_name
FROM employee m
LEFT JOIN employee e
    ON m.employee_id = e.manager_id;
--WHERE e.employee_id IS NULL;



