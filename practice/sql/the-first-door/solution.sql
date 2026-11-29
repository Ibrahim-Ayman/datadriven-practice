WITH ranked_events_user
AS (
SELECT user_id , event_name ,
    ROW_NUMBER() OVER(PARTITION BY user_id ORDER BY event_ts) AS rn
FROM app_event_deliveries aed
WHERE user_id IS NOT NULL
)

SELECT user_id , event_name 
FROM ranked_events_user
WHERE rn = 1
