create database zomato_analytics;
show databases;
show tables;
use zomato_analytics;
#----Q1-----#
CREATE TABLE EMPLOYEE (
    empno    int NOT NULL,
    ename    VARCHAR(20),
    job      VARCHAR(20) DEFAULT 'CLERK',
    mgr      int,
    hiredate DATE,
    sal      DECIMAL(10,2) CHECK (sal > 0),
    comm     DECIMAL(10,2),
    deptno   int);
INSERT INTO EMPLOYEE VALUES (7369, 'SMITH',  'CLERK',     7902, '1980-12-17',  800.00, NULL, 20);
INSERT INTO EMPLOYEE VALUES (7499, 'ALLEN',  'SALESMAN',  7698, '1981-02-20', 1600.00,  300.00, 30);
INSERT INTO EMPLOYEE VALUES (7521, 'WARD',   'SALESMAN',  7698, '1981-02-22', 1250.00,  500.00, 30);
INSERT INTO EMPLOYEE VALUES (7566, 'JONES',  'MANAGER',   7839, '1981-04-02', 2975.00, NULL, 20);
INSERT INTO EMPLOYEE VALUES (7654, 'MARTIN', 'SALESMAN',  7698, '1981-09-28', 1250.00, 1400.00, 30);
INSERT INTO EMPLOYEE VALUES (7698, 'BLAKE',  'MANAGER',   7839, '1981-05-01', 2850.00, NULL, 30);
INSERT INTO EMPLOYEE VALUES (7782, 'CLARK',  'MANAGER',   7839, '1981-06-09', 2450.00, NULL, 10);
INSERT INTO EMPLOYEE VALUES (7788, 'SCOTT',  'ANALYST',   7566, '1987-04-19', 3000.00, NULL, 20);
INSERT INTO EMPLOYEE VALUES (7839, 'KING',   'PRESIDENT', NULL, '1981-11-17', 5000.00, NULL, 10);
INSERT INTO EMPLOYEE VALUES (7844, 'TURNER', 'SALESMAN',  7698, '1981-09-08', 1500.00,   0.00, 30);
INSERT INTO EMPLOYEE VALUES (7876, 'ADAMS',  'CLERK',     7788, '1987-05-23', 1100.00, NULL, 20);
INSERT INTO EMPLOYEE VALUES (7900, 'JAMES',  'CLERK',     7698, '1981-12-03',  950.00, NULL, 30);
INSERT INTO EMPLOYEE VALUES (7902, 'FORD',   'ANALYST',   7566, '1981-12-03', 3000.00, NULL, 20);
INSERT INTO EMPLOYEE VALUES (7934, 'MILLER', 'CLERK',     7782, '1982-01-23', 1300.00, NULL, 10);
select*from employee;

#-----Q2----#
CREATE TABLE DEPT (
    deptno INT PRIMARY KEY,
    dname  VARCHAR(20),
    loc    VARCHAR(20));
INSERT INTO DEPT VALUES (10, 'OPERATIONS', 'BOSTON');
INSERT INTO DEPT VALUES (20, 'RESEARCH',   'DALLAS');
INSERT INTO DEPT VALUES (30, 'SALES',      'CHICAGO');
INSERT INTO DEPT VALUES (40, 'ACCOUNTING', 'NEW YORK');
select*from dept;

#---Q3---#
select ename,sal from employee where sal>1000;

#---Q4---#
SELECT *
FROM EMPLOYEE
WHERE hiredate < DATE '1981-10-01';

#---Q5----#
select ename from employee where ename like "_%I";

#---Q6---#
SELECT 
    ename AS Employee_Name,
    sal   AS Salary,
    sal * 0.40 AS Allowances,
    sal * 0.10 AS PF,
    sal + (sal * 0.40) - (sal * 0.10) AS Net_Salary FROM EMPLOYEE;
    
#---Q7---#
select ename, job from employee Where mgr is null;

#---Q8---#
select empno,ename,sal from employee 
order by 3 asc;

#---Q9---#
select count(distinct job) as jobs from employee;

#----Q10----#
select sal as tota_payble_sal from employee 
where job="salesman";

#---Q11---#
select deptno,job,avg(sal) as avg_monthly_sal
from employee
group by deptno,job
order by 1,2;

#---Q12---#
select e.ename as employee_name,
       e.sal as salary,
       d.dname as department_name
from employee e
join dept d
on e.deptno=d.deptno;

#----Q13--#

create table job_grades(
  grade char(2)primary key,
  lowest_sal int,
  heighest_sal int);
insert into job_grades values ('A', 0,    999);
insert into job_grades values ('B', 1000, 1999);
insert into job_grades values ('C', 2000, 2999);
insert into job_grades values ('D', 3000, 3999);
insert into job_grades values ('E', 4000, 5000);
select*from job_grades;

#---Q14---#
SELECT 
    e.ename AS last_Name,
    e.sal   AS Salary,
    j.grade AS Grade
FROM EMPLOYEE e
JOIN JOB_GRADES j
ON e.sal BETWEEN j.lowest_sal AND j.heighest_sal
ORDER BY e.sal;
select*from employee;

#--Q15---#
SELECT 
    CONCAT(e.ename, ' reports to ', m.ename) AS `Emp Report to Mgr.`
FROM EMPLOYEE e
JOIN EMPLOYEE m
ON e.mgr = m.empno;

#---Q16----#
select 
   ename,
   sal+
   case
     when comm is null then 0
     else comm
   end as total_salary
from employee;
	
#---Q17---#
select ename,sal from employee
where mod(empno,2)=1;

#---Q18---#
select
    ename,
    rank() over(order by sal desc) as org_rank,
    rank() over(partition by deptno order by sal desc) as dept_rank
from employee;

#---Q19---#
  select ename,sal
   from employee
   order by sal desc
   limit 3;

#---Q20---#
select ename,sal,deptno
from employee e
where sal=(
     select max(sal)
     from employee
     where deptno=e.deptno
);