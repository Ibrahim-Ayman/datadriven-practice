SELECT user_id
FROM event_data ed
WHERE user_id IS NOT NULL 
AND event_type = 'purchase'
GROUP BY user_id
ORDER BY user_id
