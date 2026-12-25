SELECT department , salary
FROM (
SELECT DISTINCT department , salary , 
    DENSE_RANK() OVER(PARTITION BY department ORDER BY salary DESC) dr 
FROM employees e
) 
WHERE dr = 5
