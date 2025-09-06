-- Hourly summary for the past week
SELECT 
    TIMESTAMP_TRUNC(time, HOUR) as hour_timestamp,
    EXTRACT(HOUR FROM TIMESTAMP_TRUNC(time, HOUR)) as hour_of_day,
    EXTRACT(DAYOFWEEK FROM TIMESTAMP_TRUNC(time, HOUR)) as day_of_week,
    CASE EXTRACT(DAYOFWEEK FROM TIMESTAMP_TRUNC(time, HOUR))
        WHEN 1 THEN 'Sunday'
        WHEN 2 THEN 'Monday'
        WHEN 3 THEN 'Tuesday'
        WHEN 4 THEN 'Wednesday'
        WHEN 5 THEN 'Thursday'
        WHEN 6 THEN 'Friday'
        WHEN 7 THEN 'Saturday'
    END as day_name,
    COUNT(*) as entry_count,
    SUM(max_people_detected) as total_people,
    AVG(max_people_detected) as avg_people,
    MAX(max_people_detected) as max_people
FROM 
    `isb-bigquery-project.computer_vision.traffic_patterns`
WHERE 
    time >= TIMESTAMP_SUB(CURRENT_TIMESTAMP(), INTERVAL 7 DAY)
GROUP BY 
    hour_timestamp, hour_of_day, day_of_week, day_name
ORDER BY 
    hour_timestamp DESC