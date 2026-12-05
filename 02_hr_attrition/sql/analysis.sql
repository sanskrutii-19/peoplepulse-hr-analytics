-- Assume table name: hr_employee_data
-- Overall workforce KPIs
SELECT COUNT(DISTINCT employee_id) AS headcount,
       SUM(CASE WHEN attrition='Yes' THEN 1 ELSE 0 END) AS leavers,
       ROUND(100.0*SUM(CASE WHEN attrition='Yes' THEN 1 ELSE 0 END)
             / NULLIF(COUNT(DISTINCT employee_id),0),2) AS attrition_rate_pct
FROM hr_employee_data;

-- Attrition by department
SELECT department, COUNT(*) AS headcount,
       SUM(CASE WHEN attrition='Yes' THEN 1 ELSE 0 END) AS leavers,
       ROUND(100.0*AVG(CASE WHEN attrition='Yes' THEN 1.0 ELSE 0.0 END),2) AS attrition_rate_pct
FROM hr_employee_data GROUP BY department ORDER BY attrition_rate_pct DESC;

-- Compare overtime groups
SELECT overtime, COUNT(*) AS employees,
       ROUND(100.0*AVG(CASE WHEN attrition='Yes' THEN 1.0 ELSE 0.0 END),2) AS attrition_rate_pct
FROM hr_employee_data GROUP BY overtime;

-- Attrition by satisfaction score
SELECT job_satisfaction, COUNT(*) AS employees,
       ROUND(100.0*AVG(CASE WHEN attrition='Yes' THEN 1.0 ELSE 0.0 END),2) AS attrition_rate_pct
FROM hr_employee_data GROUP BY job_satisfaction ORDER BY job_satisfaction;
