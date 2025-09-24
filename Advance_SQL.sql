Create Table EmployeeDemographics 
(EmployeeID int, 
FirstName varchar(50), 
LastName varchar(50), 
Age int, 
Gender varchar(50)
)
Create Table EmployeeSalary 
(EmployeeID int, 
JobTitle varchar(50), 
Salary int
)
Insert into EmployeeDemographics VALUES
(1001, 'Jim', 'Halpert', 30, 'Male'),
(1002, 'Pam', 'Beasley', 30, 'Female'),
(1003, 'Dwight', 'Schrute', 29, 'Male'),
(1004, 'Angela', 'Martin', 31, 'Female'),
(1005, 'Toby', 'Flenderson', 32, 'Male'),
(1006, 'Michael', 'Scott', 35, 'Male'),
(1007, 'Meredith', 'Palmer', 32, 'Female'),
(1008, 'Stanley', 'Hudson', 38, 'Male'),
(1009, 'Kevin', 'Malone', 31, 'Male')

Insert Into EmployeeSalary VALUES
(1001, 'Salesman', 45000),
(1002, 'Receptionist', 36000),
(1003, 'Salesman', 63000),
(1004, 'Accountant', 47000),
(1005, 'HR', 50000),
(1006, 'Regional Manager', 65000),
(1007, 'Supplier Relations', 41000),
(1008, 'Salesman', 48000),
(1009, 'Accountant', 42000)
Insert into EmployeeDemographics VALUES
(1011, 'Ryan', 'Howard', 26, 'Male'),
(NULL, 'Holly', 'Flax', NULL, NULL),
(1013, 'Darryl', 'Philbin', NULL, 'Male')
Insert Into EmployeeSalary VALUES
(1010, Null, 47000),
(Null, 'Salesman', 43000)

select * from EmployeeDemographics
select * from EmployeeSalary

--Inner Join
select * from EmployeeDemographics ed inner join EmployeeSalary es on
ed.EmployeeID=es.EmployeeID

-- full outer join
select * from EmployeeDemographics ed full outer join EmployeeSalary es on
ed.EmployeeID=es.EmployeeID

--left outer join
select * from EmployeeDemographics ed left outer join EmployeeSalary es on
ed.EmployeeID=es.EmployeeID

--Right outer join
select * from EmployeeDemographics ed right outer join EmployeeSalary es on ed.EmployeeID= es.EmployeeID

select ed.FirstName,LastName,ed.EmployeeID from EmployeeDemographics ed right outer join EmployeeSalary es on
ed.EmployeeID=es.EmployeeID

select JobTitle,avg(salary) from EmployeeDemographics ed join EmployeeSalary es on ed.EmployeeID= es.EmployeeID
where JobTitle='Salesman'
group by JobTitle

Create Table WareHouseEmployeeDemographics 
(EmployeeID int, 
FirstName varchar(50), 
LastName varchar(50), 
Age int, 
Gender varchar(50)
)

--Table 3 Insert:
Insert into WareHouseEmployeeDemographics VALUES
(1013, 'Darryl', 'Philbin', NULL, 'Male'),
(1050, 'Roy', 'Anderson', 31, 'Male'),
(1051, 'Hidetoshi', 'Hasagawa', 40, 'Male'),
(1052, 'Val', 'Johnson', 31, 'Female')

--Unions
select* from EmployeeDemographics union all select * from WareHouseEmployeeDemographics
order by EmployeeID

--case
select FirstName,LastName,Age,
case
when age>30 then 'Old'
when age between 27 and 30 then'Young'
else 'Baby'
end as gender_group
from EmployeeDemographics
where age is not null
order by Age

select FirstName,LastName,JobTitle,Salary,
cast(case
when JobTitle='Salesman' then Salary + Salary * .10
when JobTitle = 'Receiptionist' then Salary + (Salary * .05)
when JobTitle = 'Accountant' then Salary - (Salary * .10)
else Salary + (Salary * 0.05)
end as decimal(18,0))as Changedsalary
from EmployeeDemographics join EmployeeSalary on
EmployeeDemographics.EmployeeID=EmployeeSalary.EmployeeID

--Having clause
select * from EmployeeDemographics join EmployeeSalary 
on EmployeeDemographics.EmployeeID=EmployeeSalary.EmployeeID

select JobTitle,AVG(Salary) from EmployeeDemographics join EmployeeSalary 
on EmployeeDemographics.EmployeeID=EmployeeSalary.EmployeeID
group by JobTitle
having Avg(Salary)>49000
order by Avg(Salary)

--update
update EmployeeDemographics
set EmployeeID = 1012 
where FirstName= 'Holly' and LastName='Flax'

update EmployeeDemographics
set Age= 29, Gender= 'Female'
where EmployeeID=1012

--partition by
select EmployeeDemographics.EmployeeID,FirstName,LastName,Jobtitle,
SUM(Salary) over (partition by Jobtitle) as total_salary from EmployeeDemographics join EmployeeSalary on 
EmployeeDemographics.EmployeeID= EmployeeSalary.EmployeeID

select
Jobtitle,SUM(Salary)
from EmployeeDemographics join EmployeeSalary on EmployeeDemographics.EmployeeID=
EmployeeSalary.EmployeeID
group by
Jobtitle

select EmployeeDemographics.EmployeeID,FirstName,LastName,
Gender,Salary,COUNT(Gender) over (partition by gender) as totalender
from EmployeeDemographics join EmployeeSalary on EmployeeDemographics.EmployeeID=
EmployeeSalary.EmployeeID

--CTE

 with cte_emp as(select FirstName,LastName,Gender,Salary,
 Avg(Salary) over (partition by Gender) as AvgSalary,
 COUNT(Gender) over (partition by Gender) as Total_Gender
 from EmployeeDemographics join EmployeeSalary
 on EmployeeDemographics.EmployeeID= EmployeeSalary.EmployeeID
 where Salary> 45000)
 select * from cte_emp where FirstName = 'Angela'

 --Temp Tables

 create table #Temp_Employee(
 EmployeeId int,
 Jobtitle varchar(100),
 salary int)
 
 select * from #Temp_Employee

 insert into #Temp_Employee values('1001','HR',8000)

 insert into #Temp_Employee select * from EmployeeSalary
 
 Drop table if exists #Temo_table2
 Create table #Temo_table2
 (JobTitle varchar (50),
 Employeesperjob int,
 AvgAge int,
 Avgsalary int)

 insert into #Temo_table2
 select JobTitle,COUNT(JobTitle),AVG(Age),Avg(Salary) from EmployeeDemographics ed
 join EmployeeSalary es on ed.EmployeeID=es.EmployeeID
 group by JobTitle

 select * from #Temo_table2

 --SUbquery in select,where,from

 select EmployeeId, Salary, (select Avg(Salary) from EmployeeSalary) as All_AVG_Salary
 from EmployeeSalary

 SELECT 
    EmployeeId, 
    Salary, 
	All_AVG_Salary,
	diff,
	CASE 
        WHEN diff > 0 THEN 'Positive'
        WHEN diff < 0 THEN 'Negative'
        ELSE 'Zero'
    END AS name
	from(
SELECT EmployeeID,Salary,(select AVG(Salary) FROM EmployeeSalary) AS All_AVG_Salary, 
    (Salary - (SELECT AVG(Salary) FROM EmployeeSalary)) AS diff FROM 
    EmployeeSalary) As sub_query;

	with CTE_Employee as (
	select EmployeeId,Salary,(select AVG(Salary)from EmployeeSalary) as Avg_salary, 
	Salary - (select AVG(Salary)from EmployeeSalary) as Differences from EmployeeSalary)
	select EmployeeId,Salary,Avg_salary,Differences,
	CASE 
	when Differences > 0 then 'Positive'
	when Differences <0 then 'Negative'
	else 'Zero'
	End as name
	from CTE_Employee

--How it work with Partition by
select EmployeeID,Salary,AVG(Salary) over () from EmployeeSalary

select EmployeeID,AVG(Salary) from EmployeeSalary
group by EmployeeID

--Subquery in From
select a.EmployeeID,All_AVG_Salary from (select EmployeeID,Salary,AVG(Salary) over () All_AVG_Salary
from EmployeeSalary)a

--Subquery in where
select EmployeeID,JobTitle,Salary from EmployeeSalary where EmployeeID in (select EmployeeID from EmployeeDemographics where Age>30)

--Stored procedure
create procedure 
test
as select* from EmployeeDemographics

exec test

create procedure Temp_Employee1
as
Create table #Temo_table3
 (JobTitle varchar (50),
 Employeesperjob int,
 AvgAge int,
 Avgsalary int)

 insert into #Temo_table3
 select JobTitle,COUNT(JobTitle),AVG(Age),Avg(Salary) from EmployeeDemographics ed
 join EmployeeSalary es on ed.EmployeeID=es.EmployeeID
 group by JobTitle

 select * from #Temo_table3

 exec Temp_Employee1
 
 alter procedure Temp_Employee1
 @JobTitle nvarchar(100)
 as
 Create table #Temo_table5
 (JobTitle varchar (50),
 Employeesperjob int,
 AvgAge int,
 Avgsalary int)

 insert into #Temo_table5
 select JobTitle,COUNT(JobTitle),AVG(Age),Avg(Salary) from EmployeeDemographics ed
 join EmployeeSalary es on ed.EmployeeID=es.EmployeeID
 where JobTitle= @JobTitle
 group by JobTitle

 select * from #Temo_table5

 exec Temp_Employee1 @JobTitle = 'Salesman'

 --Copy the schema of one table to another without copying the syntax
 select * into Employeedba from EmployeeDemographics where 1=2
 select * from Employeedba

 drop table Employeedb
 --copy one table data to another table 
 select * into Employeedb from EmployeeDemographics

 --Creating view
 create view EmployeeDetails
 as
 select 
 ed.EmployeeID,ed.FirstName,es.JobTitle,es.Salary from EmployeeDemographics ed
 join EmployeeSalary es on ed.EmployeeID=es.EmployeeID

 select * from EmployeeDetails

 --Triggers
 

 create table HighSalary(
EmployeeID int,
Salary int)

create table LowSalary(
EmployeeID int,
Salary int)

Alter trigger Salary_trig
on EmployeeSalary
after insert,update
as 
begin
	insert into HighSalary (EmployeeID,Salary)
	select EmployeeID,Salary
	from inserted
	where Salary>=50000;

	insert into LowSalary (EmployeeID,Salary)
	select EmployeeID, Salary 
	from inserted
	where Salary<50000;

END;

insert into EmployeeSalary values(1019,'DAta Analyst', 79000),
(1015,'QA',30000)
insert into EmployeeSalary values(1020,'DAta Analyst', 39000),
(1014,'QA',52000)

select * from HighSalary
select * from LowSalary

select * from Employeedb
select * from EmployeeSalary

alter table Employeedb
add Bonus int;
update Employeedb
set Bonus= 1000;

CREATE FUNCTION dbo.totalsalary()
RETURNS int
AS
BEGIN
    DECLARE @Total_Salary int;
    
    SELECT @Total_Salary = SUM(salary + Bonus)
    FROM Employeedb ed
    JOIN EmployeeSalary es ON ed.EmployeeID = es.EmployeeID;

    RETURN @Total_Salary;
END;

Declare @result int
set @result= dbo.totalsalary()
select @result as Totalsalary


