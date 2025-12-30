            WHEN COALESCE(pt.salary_to, pt.salary_from) < 200000 THEN 'От 100 до 200 тысяч'
            WHEN COALESCE(pt.salary_to, pt.salary_from) < 300000 THEN 'От 200 до 300 тысяч'
            WHEN COALESCE(pt.salary_to, pt.salary_from) >= 300000 THEN 'Больше 300 тысяч'
            ELSE 'Зарплата не указана'
        END AS salary_bin_modified,
        COALESCE(pt.salary_to, pt.salary_from) AS salary_value,
        CASE 
            WHEN COALESCE(pt.salary_to, pt.salary_from) < 100000 THEN 1
            WHEN COALESCE(pt.salary_to, pt.salary_from) < 200000 THEN 2
            WHEN COALESCE(pt.salary_to, pt.salary_from) < 300000 THEN 3
            WHEN COALESCE(pt.salary_to, pt.salary_from) >= 300000 THEN 4
            ELSE 5
        END AS salary_order
    FROM public.parcing_table pt
    JOIN ranked_employers re ON pt.employer = re.employer
)
SELECT 
    employer, 
    salary_to, 
    salary_from,
    salary_bin,
    schedule, 
    employment,
    salary_bin_modified,
    salary_value
FROM categorized_salaries
WHERE salary_bin_modified != 'Зарплата не указана'
ORDER BY 
    salary_order,
    salary_value;

---Статистика по всем работодателям, в том числе тем, кто не указал вилку от и до
SELECT employer,
       COUNT(*) AS num_vacancies,
       ROUND(AVG(salary_from), 2) AS avg_salary_from,
       ROUND(AVG(salary_to), 2) AS avg_salary_to,
       employment,
       schedule
FROM public.parcing_table 
WHERE name LIKE '%Аналитик данных%' OR name LIKE '%аналитик данных%' OR name LIKE '%Системный аналитик%' OR name LIKE '%системный аналитик%'
GROUP BY employer, employment, schedule 
ORDER BY num_vacancies DESC;
;
