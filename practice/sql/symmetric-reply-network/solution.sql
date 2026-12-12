SELECT reply_to , sender_id
FROM chat_msgs cm
WHERE reply_to IS NOT NULL 
GROUP BY sender_id , reply_to

UNION all

SELECT sender_id , reply_to 
FROM chat_msgs cm
WHERE reply_to IS NOT NULL 
GROUP BY reply_to , sender_id 
ORDER BY reply_to
