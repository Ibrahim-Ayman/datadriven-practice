SELECT job_name , ROW_NUMBER()
OVER(ORDER BY rd DESC) rnk
FROM (
SELECT job_name , SUM(rows_done) rd
FROM batch_jobs bj 
GROUP BY job_name 
ORDER BY rd DESC
LIMIT 5
) as new_table
