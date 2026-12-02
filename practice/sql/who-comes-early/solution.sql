SELECT YEAR(signup_date) AS signup_year , 
    COUNT(*)::FLOAT / 7::FLOAT AS avg_monthly_signups
FROM users u
WHERE MONTH(signup_date) BETWEEN 1 AND 7 
GROUP BY YEAR(signup_date)
ORDER BY signup_year
