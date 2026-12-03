CREATE SCHEMA EmployeeAttrition;

USE EmployeeAttrition;

SELECT * FROM employeeattrition;

## How many employees have left and how many are still working?
SELECT Attrition, COUNT(*) AS Employee_Count
FROM employeeattrition
GROUP BY Attrition;

# Top 3 departments with the highest average monthly income
SELECT department, AVG(MonthlyIncome) AS AverageIncome
FROM employeeattrition
GROUP BY department
ORDER BY AverageIncome
LIMIT 3;

## Retrieve employees who have been promoted in the last 2 years and have high performance ratings (4 or 5)
SELECT EmployeeNumber, JobRole, YearsSinceLastPromotion, PerformanceRating
FROM employeeattrition
WHERE YearsSinceLastPromotion <=2
AND PerformanceRating IN (4,5);

## Identify employees who travel frequently and have high attrition rates
SELECT BusinessTravel, COUNT(*) AS EmployeeCount,
	   COUNT(CASE WHEN Attrition = 'YES' THEN 1 END) AS AttritionCount,
       (COUNT(CASE WHEN Attrition = 'YES' THEN 1 END) *100/ COUNT(*)) AS AttritionRate
FROM employeeattrition
GROUP BY BusinessTravel
ORDER BY AttritionRate;       

## Find the department with the highest average work-life balance score
SELECT Department, AVG(WorkLifeBalance) AS AvgWorkLifeBalance
FROM employeeattrition
GROUP BY Department
ORDER BY AvgWorkLifeBalance DESC
LIMIT 1;

## List employees who have worked for the company for more than 10 years but have never been promoted
SELECT EmployeeNumber, JobRole, YearsAtCompany, YearsSinceLastPromotion
FROM employeeattrition
WHERE YearsAtCompany> 10
AND YearsSinceLastPromotion =0;

## Find the average age of employees in each job role who have left the company
SELECT JobRole, AVG(YearsAtCompany) AS AvgAgeOfAttrition
FROM employeeattrition
WHERE Attrition = 'YES'
GROUP BY JobRole
ORDER BY AvgAgeOfAttrition DESC;

## Show Employees With More Than 10 Years at the Company
SELECT EmployeeNumber, JobRole, YearsAtCompany
FROM employeeattrition
WHERE YearsAtCompany> 10;

## What is the average total working experience of employees who left and stayed?
SELECT Attrition,
    ROUND(AVG(TotalWorkingYears), 2) AS Average_Working_Years
FROM employeeattrition
GROUP BY Attrition;

## Does distance from home relate to employee attrition?
SELECT Attrition,
    ROUND(AVG(DistanceFromHome), 2) AS Average_Distance
FROM employeeattrition
GROUP BY Attrition;

## Do employees who leave have lower average salaries?
SELECT Attrition,
    COUNT(*) AS Total_Employees,
    ROUND(AVG(MonthlyIncome), 2) AS Average_Monthly_Income
FROM employeeattrition
GROUP BY Attrition;