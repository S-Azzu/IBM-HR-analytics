create database Ibm_Hr; 
use  Ibm_Hr;

CREATE TABLE employee_attrition (
  Age INT,
  Attrition VARCHAR(10),
  BusinessTravel VARCHAR(50),
  DailyRate INT,
  Department VARCHAR(50),
  DistanceFromHome INT,
  Education INT,
  EducationField VARCHAR(50),
  EmployeeCount INT,
  EmployeeNumber INT,
  EnvironmentSatisfaction INT,
  Gender VARCHAR(10),
  HourlyRate INT,
  JobInvolvement INT,
  JobLevel INT,
  JobRole VARCHAR(50),
  JobSatisfaction INT,
  MaritalStatus VARCHAR(50),
  MonthlyIncome INT,
  MonthlyRate INT,
  NumCompaniesWorked INT,
  Over18 VARCHAR(5),
  OverTime VARCHAR(5),
  PercentSalaryHike INT,
  PerformanceRating INT,
  RelationshipSatisfaction INT,
  StandardHours INT,
  StockOptionLevel INT,
  TotalWorkingYears INT,
  TrainingTimesLastYear INT,
  WorkLifeBalance INT,
  YearsAtCompany INT,
  YearsInCurrentRole INT,
  YearsSinceLastPromotion INT,
  YearsWithCurrManager INT
);

Select * from employee_attrition;

-- 1.Overall attrition Rate
SELECT 
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) AS Employees_Left,
    ROUND(SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END)/COUNT(*)*100,2) AS Attrition_Percentage
FROM employee_attrition;

-- 2.Attrition by Department

SELECT 
    Department,
    COUNT(*) AS Total,
    SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) AS Employees_Left,
    ROUND(SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END)/COUNT(*)*100,2) AS Attrition_Rate
FROM employee_attrition
GROUP BY Department
ORDER BY Attrition_Rate DESC;


-- Attrition by Jobrole
SELECT 
    JobRole,
    COUNT(*) AS Total,
    SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) AS Employees_Left,
    ROUND(SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END)/COUNT(*)*100,2) AS Attrition_Rate
FROM employee_attrition
GROUP BY JobRole
ORDER BY Attrition_Rate DESC;

-- Attrition by Gender
SELECT 
    Gender,
    COUNT(*) AS Total,
    SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) AS Employees_Left,
    ROUND(SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END)/COUNT(*)*100,2) AS Attrition_Rate
FROM employee_attrition
GROUP BY Gender;

-- 6.Attrition by Age Group
SELECT 
    CASE 
        WHEN Age < 30 THEN 'Under 30'
        WHEN Age BETWEEN 30 AND 40 THEN '30-40'
        WHEN Age BETWEEN 41 AND 50 THEN '41-50'
        ELSE '51+' 
    END AS Age_Group,
    COUNT(*) AS Total,
    SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) AS Employees_Left,
    ROUND(SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END)/COUNT(*)*100,2) AS Attrition_Rate
FROM employee_attrition
GROUP BY Age_Group
ORDER BY Attrition_Rate DESC;

-- 7.Attrition by Education
SELECT 
    EducationField,
    COUNT(*) AS Total,
    SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) AS Employees_Left,
    ROUND(SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END)/COUNT(*)*100,2) AS Attrition_Rate
FROM employee_attrition
GROUP BY EducationField
ORDER BY Attrition_Rate DESC;

-- 8.Attrition by Business Travel
SELECT 
    BusinessTravel,
    COUNT(*) AS Total,
    SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) AS Employees_Left,
    ROUND(SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END)/COUNT(*)*100,2) AS Attrition_Rate
FROM employee_attrition
GROUP BY BusinessTravel
ORDER BY Attrition_Rate DESC;

-- 9.Attrition Vs Job satisfaction
SELECT 
    JobSatisfaction,
    COUNT(*) AS Total,
    SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) AS Employees_Left,
    ROUND(SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END)/COUNT(*)*100,2) AS Attrition_Rate
FROM employee_attrition
GROUP BY JobSatisfaction
ORDER BY JobSatisfaction;

-- 10.Attrition by YearsAtCompany
SELECT 
    CASE 
        WHEN YearsAtCompany < 3 THEN '0-2 Years'
        WHEN YearsAtCompany BETWEEN 3 AND 6 THEN '3-6 Years'
        WHEN YearsAtCompany BETWEEN 7 AND 10 THEN '7-10 Years'
        ELSE '10+ Years' 
    END AS Tenure_Group,
    COUNT(*) AS Total,
    SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) AS Employees_Left,
    ROUND(SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END)/COUNT(*)*100,2) AS Attrition_Rate
FROM employee_attrition
GROUP BY Tenure_Group
ORDER BY Attrition_Rate DESC;

-- 11.Attrition by DistanceFromHome
SELECT 
    CASE 
        WHEN DistanceFromHome <= 5 THEN '0–5 km'
        WHEN DistanceFromHome BETWEEN 6 AND 10 THEN '6–10 km'
        WHEN DistanceFromHome BETWEEN 11 AND 20 THEN '11–20 km'
        ELSE '21+ km'
    END AS DistanceGroup,
    COUNT(*) AS Total,
    SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) AS Employees_Left,
    ROUND(SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END)/COUNT(*)*100,2) AS Attrition_Rate
FROM employee_attrition
GROUP BY DistanceGroup
ORDER BY Attrition_Rate DESC;

-- 12.Attrition by Training Times Last Year
SELECT 
    TrainingTimesLastYear,
    COUNT(*) AS Total,
    SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) AS Employees_Left,
    ROUND(SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END)/COUNT(*)*100,2) AS Attrition_Rate
FROM employee_attrition
GROUP BY TrainingTimesLastYear
ORDER BY Attrition_Rate DESC;