SELECT repo_name , COUNT(*) success_count
FROM ci_builds cb
WHERE status = 'success'
GROUP BY repo_name
ORDER BY success_count DESC
