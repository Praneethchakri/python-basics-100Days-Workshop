select * from employee;
select * from deportments;

--Find employees who are not assigned to any existing department.
select e.*,d.* from employee e
left join
deportments d
on
e.deportment_id= d.deportment_id
where e.deportment_id is null;


--Find departments that currently have no employees.

select d.* from deportments d
left join
employee e
on
e.deportment_id = d.deportment_id
where e.deportment_id is null;

--Display employee name, salary and department name for employees earning above ₹50,000.

select e.employee_name,e.salary,d.deportment_name from employee e
join
deportments d
on
e.deportment_id = d.deportment_id
where e.salary>=75000;

--Find employees working in either IT or Finance departments.
select * from employee e
join
deportments d
on
e.deportment_id = d.deportment_id
where d.deportment_name= 'FINANCE' or d.deportment_name = 'IT';

--Display employee and department details sorted by department name and employee salary.

select e.*,d.* from employee e
join
deportments d
on
e.deportment_id = d.deportment_id
order by d.deportment_name,e.salary desc;

--Find departments having at least one employee.
--Display employee count for every department, including departments with zero employees.

select d.deportment_id,d.deportment_name,count(e.deportment_id) employee_count from deportments d
left join
employee e
on
e.deportment_id = d.deportment_id
group by d.deportment_id,d.deportment_name
order by d.deportment_id;

SELECT d.deportment_id,
       d.deportment_name,
       COUNT(e.deportment_id) AS employee_count
FROM deportments d
LEFT JOIN employee e
    ON e.deportment_id = d.deportment_id
GROUP BY d.deportment_id, d.deportment_name
ORDER BY d.deportment_id;



