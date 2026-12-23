SELECT server_name , COUNT(*) AS error_count
FROM server_logs sl
WHERE log_level = 'ERROR'
GROUP BY server_name
ORDER BY error_count DESC , server_name
LIMIT 1
