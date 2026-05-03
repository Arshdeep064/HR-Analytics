CREATE DATABASE hr_analysis_project
USE hr_analysis_project

SELECT * FROM hr_employee_analysis

----------------------------------------------------------------------------------------------------------------------------
--HR Business Insights Questions
----------------------------------------------------------------------------------------------------------------------------

----------------------------------------------------------------------------------------------------------------------------
-- SECTION 1: BEGINNER LEVEL (Q1 - Q5)
----------------------------------------------------------------------------------------------------------------------------

--1. How many employees are in each department ?

SELECT 
	department,
	COUNT(employee_id) AS total_employees
FROM hr_employee_analysis
GROUP BY department
ORDER BY total_employees DESC

--❓ Business Problem :- Company does not know headcount per department.

--🚀 Impact :-
			--Helps in workforce planning
			--Identifies understaffed departments

----------------------------------------------------------------------------------------------------------------------------

--2. What is the average salary in each department ?

SELECT 
	department,
	ROUND(AVG(salary),2) AS avg_salary
FROM hr_employee_analysis
GROUP BY department
ORDER BY avg_salary DESC

--❓ Business Problem :- No visibility into salary across departments.

--🚀 Impact :-
			--Helps fix pay gaps
			--Supports salary benchmarking

----------------------------------------------------------------------------------------------------------------------------

--3. How many employees left the company vs still working ?

SELECT 
	attrition,
	COUNT(employee_id) AS total
FROM hr_employee_analysis
GROUP BY attrition

--❓ Business Problem :- Company does not know attrition numbers.

--🚀 Impact :-
			--Tracks employee turnover
			--Helps plan retention programs

----------------------------------------------------------------------------------------------------------------------------

--4. How many male and female employees are there ?

SELECT 
	gender,
	COUNT(employee_id) AS total_employees
FROM hr_employee_analysis
GROUP BY gender

--❓ Business Problem :- No gender diversity visibility.

--🚀 Impact :-
			--Supports diversity and inclusion goals
			--Helps equal pay analysis

----------------------------------------------------------------------------------------------------------------------------

--5. What is the average age of employees in each job role ?

SELECT 
	job_role,
	ROUND(AVG(age),1) AS avg_age
FROM hr_employee_analysis
GROUP BY job_role
ORDER BY avg_age DESC

--❓ Business Problem :- Company cannot plan succession without knowing age per role.

--🚀 Impact :-
			--Supports succession planning
			--Identifies aging workforce risks

----------------------------------------------------------------------------------------------------------------------------
-- SECTION 2: CASE STATEMENT QUESTIONS (Q6 - Q7)
----------------------------------------------------------------------------------------------------------------------------

--6. Put employees into salary bands - Low, Mid, High, Executive.

SELECT 
	CASE 
		WHEN salary <= 40000 THEN 'Low'
		WHEN salary BETWEEN 40001 AND 70000 THEN 'Mid'
		WHEN salary BETWEEN 70001 AND 100000 THEN 'High'
		ELSE 'Executive'
	END AS salary_band,
	COUNT(employee_id) AS total_employees
FROM hr_employee_analysis
GROUP BY CASE 
		WHEN salary <= 40000 THEN 'Low'
		WHEN salary BETWEEN 40001 AND 70000 THEN 'Mid'
		WHEN salary BETWEEN 70001 AND 100000 THEN 'High'
		ELSE 'Executive'
	END

--❓ Business Problem :- No salary band classification exists.

--🚀 Impact :-
			--Helps in salary structure planning
			--Supports pay grade decisions

----------------------------------------------------------------------------------------------------------------------------

--7. Label employees as High Risk, Medium Risk or Low Risk of leaving.

SELECT 
	employee_id,
	employee_name,
	job_satisfaction,
	years_at_company,
	CASE 
		WHEN job_satisfaction <= 2 AND years_at_company <= 3 THEN 'High Risk'
		WHEN job_satisfaction = 3 THEN 'Medium Risk'
		ELSE 'Low Risk'
	END AS attrition_risk
FROM hr_employee_analysis
ORDER BY job_satisfaction ASC

--❓ Business Problem :- HR cannot identify who might leave soon.

--🚀 Impact :-
			--Enables early retention action
			--Reduces attrition cost

----------------------------------------------------------------------------------------------------------------------------
-- SECTION 3: AGGREGATION QUESTIONS (Q8 - Q10)
----------------------------------------------------------------------------------------------------------------------------

--8. What is total salary cost, average salary and headcount by department ?

SELECT 
	department,
	COUNT(employee_id) AS headcount,
	ROUND(SUM(salary),2) AS total_salary_cost,
	ROUND(AVG(salary),2) AS avg_salary
FROM hr_employee_analysis
GROUP BY department
ORDER BY total_salary_cost DESC

--❓ Business Problem :- No consolidated salary cost view per department.

--🚀 Impact :-
			--Helps budget planning
			--Identifies highest cost departments

----------------------------------------------------------------------------------------------------------------------------

--9. What is the estimated attrition cost per department ?
-- (Attrition cost = 6 months salary)

SELECT 
	department,
	COUNT(CASE WHEN attrition = 'Yes' THEN 1 END) AS employees_left,
	ROUND(SUM(CASE WHEN attrition = 'Yes' THEN salary * 0.5 END),2) AS attrition_cost
FROM hr_employee_analysis
GROUP BY department
ORDER BY attrition_cost DESC

--❓ Business Problem :- Company cannot calculate financial loss from attrition.

--🚀 Impact :-
			--Justifies spending on retention programs
			--Highlights most affected departments

----------------------------------------------------------------------------------------------------------------------------

--10. What is average training hours and performance score by education level ?

SELECT 
	education_level,
	ROUND(AVG(training_hours),2) AS avg_training_hours,
	ROUND(AVG(performance_score),2) AS avg_performance
FROM hr_employee_analysis
GROUP BY education_level
ORDER BY avg_performance DESC

--❓ Business Problem :- No insight into training vs performance by education.

--🚀 Impact :-
			--Links training to performance outcomes
			--Helps plan smarter training budgets

----------------------------------------------------------------------------------------------------------------------------
-- SECTION 4: GROUP BY WITH HAVING QUESTIONS (Q11 - Q15)
----------------------------------------------------------------------------------------------------------------------------

--11. Which departments have average salary more than 60,000 ?

SELECT 
	department,
	ROUND(AVG(salary),2) AS avg_salary
FROM hr_employee_analysis
GROUP BY department
HAVING AVG(salary) > 60000
ORDER BY avg_salary DESC

--❓ Business Problem :- Company cannot quickly find high cost departments.

--🚀 Impact :-
			--Supports cost control decisions
			--Helps compare cost vs performance

----------------------------------------------------------------------------------------------------------------------------

--12. Which job roles have more than 20 employees and low satisfaction ?

SELECT 
	job_role,
	COUNT(employee_id) AS total_employees,
	ROUND(AVG(job_satisfaction),2) AS avg_satisfaction
FROM hr_employee_analysis
GROUP BY job_role
HAVING COUNT(employee_id) > 20 AND AVG(job_satisfaction) < 3
ORDER BY avg_satisfaction ASC

--❓ Business Problem :- Large unhappy teams are a big attrition risk.

--🚀 Impact :-
			--Flags roles needing urgent HR attention
			--Reduces mass resignation risk

----------------------------------------------------------------------------------------------------------------------------

--13. Which departments have more than 10 employees who left ?

SELECT 
	department,
	COUNT(CASE WHEN attrition = 'Yes' THEN 1 END) AS employees_left
FROM hr_employee_analysis
GROUP BY department
HAVING COUNT(CASE WHEN attrition = 'Yes' THEN 1 END) > 10
ORDER BY employees_left DESC

--❓ Business Problem :- HR cannot spot departments with alarming attrition.

--🚀 Impact :-
			--Enables targeted retention per department
			--Reduces overall attrition cost

----------------------------------------------------------------------------------------------------------------------------

--14. Which education levels have average training hours more than 40 ?

SELECT 
	education_level,
	ROUND(AVG(training_hours),2) AS avg_training_hours,
	COUNT(employee_id) AS total_employees
FROM hr_employee_analysis
GROUP BY education_level
HAVING AVG(training_hours) > 40
ORDER BY avg_training_hours DESC

--❓ Business Problem :- Company cannot see which groups are over-trained vs under-trained.

--🚀 Impact :-
			--Optimizes training budget allocation
			--Improves training ROI

----------------------------------------------------------------------------------------------------------------------------

--15. Which job roles have total salary cost above 500,000 ?

SELECT 
	job_role,
	ROUND(SUM(salary),2) AS total_salary_cost,
	COUNT(employee_id) AS total_employees
FROM hr_employee_analysis
GROUP BY job_role
HAVING SUM(salary) > 500000
ORDER BY total_salary_cost DESC

--❓ Business Problem :- High cost roles are not visible to management.

--🚀 Impact :-
			--Identifies expensive roles vs their output
			--Supports smarter hiring decisions

----------------------------------------------------------------------------------------------------------------------------
-- SECTION 5: ALTER, UPDATE + 2 BONUS QUESTIONS (Q16 - Q20)
----------------------------------------------------------------------------------------------------------------------------

--16. Add a new column performance_grade in the table.

ALTER TABLE hr_employee_analysis
ADD performance_grade VARCHAR(5)

--❓ Business Problem :- No performance grade column exists.

--🚀 Impact :-
			--Enables structured appraisal tracking
			--Links grade to salary increment

----------------------------------------------------------------------------------------------------------------------------

--17. Update performance_grade based on performance_score.

UPDATE hr_employee_analysis
SET performance_grade = 
	CASE 
		WHEN performance_score >= 4.5 THEN 'A+'
		WHEN performance_score >= 4.0 THEN 'A'
		WHEN performance_score >= 3.5 THEN 'B+'
		WHEN performance_score >= 3.0 THEN 'B'
		ELSE 'C'
	END

SELECT performance_grade, COUNT(*) AS total
FROM hr_employee_analysis
GROUP BY performance_grade
ORDER BY performance_grade

--❓ Business Problem :- Raw scores are hard to communicate in appraisals.

--🚀 Impact :-
			--Simplifies appraisal process
			--Supports grade-based increment policy

----------------------------------------------------------------------------------------------------------------------------

--18. Add salary_hike_percent column and update it based on performance grade.

ALTER TABLE hr_employee_analysis
ADD salary_hike_percent DECIMAL(5,2)

UPDATE hr_employee_analysis
SET salary_hike_percent = 
	CASE 
		WHEN performance_grade = 'A+' THEN 20.00
		WHEN performance_grade = 'A'  THEN 15.00
		WHEN performance_grade = 'B+' THEN 10.00
		WHEN performance_grade = 'B'  THEN 7.00
		ELSE 3.00
	END

SELECT performance_grade, salary_hike_percent, COUNT(*) AS total_employees
FROM hr_employee_analysis
GROUP BY performance_grade, salary_hike_percent
ORDER BY salary_hike_percent DESC

--❓ Business Problem :- No standard hike policy linked to performance.

--🚀 Impact :-
			--Automates increment decisions
			--Rewards top performers fairly

----------------------------------------------------------------------------------------------------------------------------

--19. Which employees have been at company more than 10 years but still low salary ?

SELECT 
	employee_id,
	employee_name,
	department,
	years_at_company,
	salary
FROM hr_employee_analysis
WHERE years_at_company > 10 AND salary < 50000
ORDER BY years_at_company DESC

--❓ Business Problem :- Long serving employees may be underpaid and at risk of leaving.

--🚀 Impact :-
			--Prevents loyalty-based attrition
			--Helps correct salary anomalies

----------------------------------------------------------------------------------------------------------------------------

--20. Full HR Summary - attrition rate, avg salary and avg satisfaction by department.

SELECT 
	department,
	COUNT(employee_id) AS total_employees,
	COUNT(CASE WHEN attrition = 'Yes' THEN 1 END) AS left_employees,
	ROUND(AVG(salary),2) AS avg_salary,
	ROUND(AVG(job_satisfaction),2) AS avg_satisfaction,
	ROUND(AVG(performance_score),2) AS avg_performance
FROM hr_employee_analysis
GROUP BY department
ORDER BY left_employees DESC

--❓ Business Problem :- HR has no single report to see full department health.

--🚀 Impact :-
			--Gives leadership a full HR overview
			--Enables faster data-driven decisions
