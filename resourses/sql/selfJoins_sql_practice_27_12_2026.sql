select * from employee;
select * from deportments;

--Display employee name and their manager name.
select e.employee_name as EmployeeName,m.employee_name as ManagerName from employee e
left join
employee m
on
e.manager_id= m.employee_id;

--Find all employees reporting to a particular manager.

select e.* from employee e
join
employee m
on
e.manager_id = m.employee_id
where e.manager_id=101;


---Evening Session

select * from employee;
select * from deportments;
--Find all employees reporting to a particular manager
select e.* from employee e
join
employee m
on
e.manager_id = m.employee_id
where e.manager_id=101;

--Find managers who have at least one employee reporting to them.

select
    count(e.employee_id) as reportingEmployees,
    m.employee_name
from employee e
inner  join employee m
    on
m.employee_id = e.manager_id
group by
    m.employee_name,
    m.employee_id
order by reportingEmployees desc;
--refined by chat GPT
SELECT
    m.employee_id,
    m.employee_name,
    COUNT(e.employee_id) AS reporting_employees
FROM employee e
INNER JOIN employee m
    ON m.employee_id = e.manager_id
GROUP BY
    m.employee_id,
    m.employee_name
ORDER BY
    reporting_employees DESC;


--Find managers who do not have any assigned employees.


select
    count(e.employee_id) as reportingEmployee,
    m.employee_name as ManagerName
from
    employee e
right join
    employee m
on
    e.manager_id=m.employee_id
group by
    m.employee_name
having count(e.employee_id)=0; --having  new learning
--offset 3 rows fetch next 5 rows ONLY;


--Find employees who are not managers.


select e.employee_id,e.employee_name from employee e
left join
    employee m
on
e.employee_id = m.manager_id
where m.employee_id is null;

--Display managers and the number of employees reporting to each.
select e.employee_id, e.employee_name,COUNT(e.employee_id) from employee e
join
employee m
on
e.employee_id = m.manager_id
group by e.employee_name,
e.employee_id;


--Find employees whose salary is lower than their manager's salary.

select e.employee_name,e.salary,m.employee_name as managerName,m.salary as managerSalary from employee e
join
employee m
on
e.manager_id = m.employee_id
where e.salary < m.salary;

--Display employee, manager and department names together.

select e.employee_name,m.employee_name as Manager_name,d.deportment_name from employee e
inner join
    employee m
on
    e.manager_id = m.employee_id
inner join
    deportments d
on
    d.deportment_id = e.deportment_id;


--Find managers who have more than two direct reports.

select m.employee_name ,count(e.employee_id) as reportingEmployees from employee m
join
employee e
on
e.manager_id = m.employee_id
group by m.employee_name
having count(e.employee_id) > 1;



