-- SQL Functions Assignment Solutions
-- Author: BAHATI Steven
-- Date: 2025-08-03

-- 1. Concatenate first and last name as full_name.
SELECT employee_id, CONCAT(first_name, ' ', last_name) AS full_name FROM employees;

-- 2. Convert all employee names to lowercase.
SELECT employee_id, LOWER(first_name) AS first_name_lower, LOWER(last_name) AS last_name_lower FROM employees;

-- 3. Extract first 3 letters of the employee's first name.
SELECT employee_id, SUBSTRING(first_name, 1, 3) AS first_three_letters FROM employees;

-- 4. Replace '@company.com' in email with '@org.com'.
SELECT employee_id, REPLACE(email, '@company.com', '@org.com') AS updated_email FROM employees;

-- 5. Trim spaces from a padded string (example) and from first_name.
SELECT TRIM('  tax  ') AS trimmed_literal, TRIM(first_name) AS trimmed_first_name FROM employees;

-- 6. Count characters in an employee’s full name.
SELECT employee_id, CONCAT(first_name, ' ', last_name) AS full_name,
       LENGTH(CONCAT(first_name, ' ', last_name)) AS name_length
FROM employees;

-- 7. Find position of '@' in email using INSTR()/CHARINDEX().
SELECT employee_id, INSTR(email, '@') AS at_position FROM employees;

-- 8. Add 'Mr.' or 'Ms.' before names based on gender.
SELECT employee_id,
       CONCAT(
         CASE 
           WHEN gender = 'M' THEN 'Mr. '
           WHEN gender = 'F' THEN 'Ms. '
           ELSE ''
         END,
         first_name, ' ', last_name
       ) AS titled_name
FROM employees;

-- 9. Format project names to uppercase.
SELECT project_id, UPPER(project_name) AS project_name_upper FROM projects;

-- 10. Remove any dashes from project names.
SELECT project_id, REPLACE(project_name, '-', '') AS sanitized_project_name FROM projects;

-- 11. Create a label like "Emp: John Doe (HR)".
SELECT e.employee_id,
       CONCAT('Emp: ', e.first_name, ' ', e.last_name, ' (', d.department_name, ')') AS label
FROM employees e
LEFT JOIN departments d ON e.department_id = d.department_id;

-- 12. Check email length for each employee.
SELECT employee_id, email, LENGTH(email) AS email_length FROM employees;

-- 13. Extract last name only from email (before @)
SELECT employee_id, email,
       SUBSTRING(
         SUBSTRING_INDEX(email, '@', 1),
         LOCATE('.', SUBSTRING_INDEX(email, '@', 1)) + 1
       ) AS last_name_from_email
FROM employees;

-- 14. Format: "LASTNAME, Firstname".
SELECT employee_id, CONCAT(UPPER(last_name), ', ', first_name) AS formatted_name FROM employees;

-- 15. Add "(Active)" next to employee names who have current projects.
SELECT e.employee_id,
       CONCAT(
         e.first_name, ' ', e.last_name,
         CASE 
           WHEN EXISTS (
             SELECT 1
             FROM employee_projects ep
             JOIN projects p ON ep.project_id = p.project_id
             WHERE ep.employee_id = e.employee_id
               AND (p.end_date IS NULL OR p.end_date >= CURRENT_DATE)
           ) THEN ' (Active)'
           ELSE ''
         END
       ) AS name_with_status
FROM employees e;

-- Section: Numeric Function Exercises

-- 16. Round salary to the nearest whole number.
SELECT employee_id, salary, ROUND(salary, 0) AS rounded_salary FROM employees;

-- 17. Show only even salaries using MOD.
SELECT employee_id, salary
FROM employees
WHERE MOD(ROUND(salary), 2) = 0;

-- 18. Show difference between two project end/start dates.
SELECT project_id, project_name, DATEDIFF(end_date, start_date) AS project_duration_days
FROM projects
WHERE end_date IS NOT NULL;

-- 19. Show absolute difference in salaries between two employees (example pair 102 and 103).
SELECT ABS(
    (SELECT salary FROM employees WHERE employee_id = 102) -
    (SELECT salary FROM employees WHERE employee_id = 103)
) AS salary_difference;

-- 20. Raise salary by 10%.
SELECT employee_id, salary, salary * 1.10 AS salary_plus_10_percent FROM employees;

-- 21. Generate a random number for testing IDs.
SELECT employee_id, RAND() AS random_value FROM employees;

-- 22. Use CEIL and FLOOR on a floating salary.
SELECT employee_id, salary, CEIL(salary) AS salary_ceil, FLOOR(salary) AS salary_floor FROM employees;

-- 23. Use LENGTH() on phone numbers (assumes phone_number column exists).
SELECT employee_id, phone_number, LENGTH(phone_number) AS phone_length FROM employees;

-- 24. Categorize salary: High/Medium/Low using CASE.
SELECT employee_id, salary,
       CASE
         WHEN salary >= 5000 THEN 'High'
         WHEN salary >= 3000 THEN 'Medium'
         ELSE 'Low'
       END AS salary_category
FROM employees;

-- 25. Count digits in salary amount (remove decimal point).
SELECT employee_id, salary,
       LENGTH(REPLACE(CAST(ROUND(salary, 2) AS CHAR), '.', '')) AS digit_count
FROM employees;

-- Section: Date/Time Function Exercises

-- 26. Show today's date.
SELECT CURRENT_DATE AS today;

-- 27. Calculate how many days an employee has worked.
SELECT employee_id, hire_date,
       DATEDIFF(CURRENT_DATE, hire_date) AS days_worked
FROM employees;

-- 28. Show employees hired in the current year.
SELECT employee_id, first_name, last_name, hire_date
FROM employees
WHERE EXTRACT(YEAR FROM hire_date) = EXTRACT(YEAR FROM CURRENT_DATE);

-- 29. Display current date and time.
SELECT NOW() AS current_datetime;

-- 30. Extract the year, month, and day from hire_date.
SELECT employee_id, hire_date,
       EXTRACT(YEAR FROM hire_date) AS hire_year,
       EXTRACT(MONTH FROM hire_date) AS hire_month,
       EXTRACT(DAY FROM hire_date) AS hire_day
FROM employees;

-- 31. Show employees hired before 2020.
SELECT employee_id, first_name, last_name, hire_date
FROM employees
WHERE hire_date < '2020-01-01';

-- 32. List projects that ended in the last 30 days.
SELECT project_id, project_name, end_date
FROM projects
WHERE end_date IS NOT NULL
  AND end_date >= DATE_SUB(CURRENT_DATE, INTERVAL 30 DAY)
  AND end_date <= CURRENT_DATE;

-- 33. Calculate total days between project start and end dates.
SELECT project_id, project_name,
       DATEDIFF(end_date, start_date) AS duration_days
FROM projects
WHERE end_date IS NOT NULL;

-- 34. Format date to 'July 23, 2025'.
SELECT project_id,
       CONCAT(DATE_FORMAT(start_date, '%M'), ' ', DAY(start_date), ', ', YEAR(start_date)) AS formatted_start
FROM projects;

-- 35. Show 'Ongoing' if project has NULL end_date.
SELECT project_id, project_name,
       CASE
         WHEN end_date IS NULL THEN 'Ongoing'
         ELSE 'Completed'
       END AS status_label
FROM projects;

-- Section: Conditional Function Exercises

-- 36. Use CASE to label salaries.
SELECT employee_id, salary,
       CASE
         WHEN salary >= 5000 THEN 'High'
         WHEN salary >= 3000 THEN 'Medium'
         ELSE 'Low'
       END AS salary_label
FROM employees;

-- 37. Use COALESCE to show 'No Email' if email is NULL.
SELECT employee_id, COALESCE(email, 'No Email') AS email_display FROM employees;

-- 38. If hire_date < 2015, mark as 'Veteran'.
SELECT employee_id, hire_date,
       CASE
         WHEN hire_date < '2015-01-01' THEN 'Veteran'
         ELSE 'Regular'
       END AS veteran_status
FROM employees;

-- 39. If salary is NULL, default it to 3000.
SELECT employee_id, COALESCE(salary, 3000.00) AS salary_with_default FROM employees;

-- 40. Categorize departments (IT, HR, Other).
SELECT department_id, department_name,
       CASE
         WHEN department_name = 'Information Technology' THEN 'IT'
         WHEN department_name = 'Human Resources' THEN 'HR'
         ELSE 'Other'
       END AS dept_category
FROM departments;

-- 41. If employee has no project, mark as 'Unassigned'.
SELECT e.employee_id, CONCAT(e.first_name, ' ', e.last_name) AS name,
       CASE
         WHEN ep.employee_id IS NULL THEN 'Unassigned'
         ELSE 'Assigned'
       END AS assignment_status
FROM employees e
LEFT JOIN employee_projects ep ON e.employee_id = ep.employee_id;

-- 42. Show tax band based on salary.
SELECT employee_id, salary,
       CASE
         WHEN salary >= 6000 THEN 'Top'
         WHEN salary >= 4000 THEN 'Middle'
         ELSE 'Basic'
       END AS tax_band
FROM employees;

-- 43. Nested CASE to label project duration.
SELECT project_id, project_name,
       CASE
         WHEN end_date IS NULL THEN 'Ongoing'
         ELSE
           CASE
             WHEN DATEDIFF(end_date, start_date) < 180 THEN 'Short'
             WHEN DATEDIFF(end_date, start_date) <= 365 THEN 'Medium'
             ELSE 'Long'
           END
       END AS duration_label
FROM projects;

-- 44. CASE with MOD to show even/odd salary IDs.
SELECT employee_id, salary,
       CASE
         WHEN MOD(employee_id, 2) = 0 THEN 'Even ID'
         ELSE 'Odd ID'
       END AS id_parity
FROM employees;

-- 45. Combine COALESCE + CONCAT for fallback names.
SELECT employee_id,
       CONCAT(
         COALESCE(first_name, 'First'),
         ' ',
         COALESCE(last_name, 'Last')
       ) AS display_name
FROM employees;

-- 46. CASE with LENGTH(): if name length > 10, label 'Long Name'.
SELECT employee_id, CONCAT(first_name, ' ', last_name) AS full_name,
       CASE
         WHEN LENGTH(CONCAT(first_name, ' ', last_name)) > 10 THEN 'Long Name'
         ELSE 'Short Name'
       END AS name_length_label
FROM employees;

-- 47. CASE + UPPER(): if email has 'TEST', mark as dummy account.
SELECT employee_id, email,
       CASE
         WHEN UPPER(email) LIKE '%TEST%' THEN 'Dummy Account'
         ELSE 'Real Account'
       END AS account_type
FROM employees;

-- 48. Show seniority based on hire year.
SELECT employee_id, hire_date,
       CASE
         WHEN EXTRACT(YEAR FROM hire_date) < 2018 THEN 'Senior'
         ELSE 'Junior'
       END AS seniority
FROM employees;

-- 49. Salary increment range.
SELECT employee_id, salary,
       CASE
         WHEN salary < 4000 THEN 'Low bump'
         WHEN salary <= 5500 THEN 'Standard bump'
         ELSE 'High bump'
       END AS increment_range
FROM employees;

-- 50. Anniversary this month.
SELECT employee_id, hire_date,
       CASE
         WHEN EXTRACT(MONTH FROM hire_date) = EXTRACT(MONTH FROM CURRENT_DATE) THEN 'Anniversary this month'
         ELSE 'No'
       END AS anniversary_flag
FROM employees;
