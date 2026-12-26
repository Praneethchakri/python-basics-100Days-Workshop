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


