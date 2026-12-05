WITH flag_grouped_ranked
AS (
SELECT flag_name , 
    owner , 
    enabled	,
    updated,
    ROW_NUMBER() 
    OVER(PARTITION  BY flag_name ORDER BY updated DESC) rn
FROM feat_flags ff
ORDER BY flag_name
)
SELECT flag_name , 
    owner , 
    enabled	,
    updated last_changed
FROM flag_grouped_ranked
WHERE rn = 1
ORDER BY last_changed DESC
