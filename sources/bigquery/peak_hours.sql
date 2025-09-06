-- Peak hours analysis for today
SELECT 
    EXTRACT(HOUR FROM time) as hour,
    COUNT(*) as readings,
    AVG(max_people_detected) as avg_count,
    MAX(max_people_detected) as max_count,
    SUM(max_people_detected) as total_count
FROM 
    `isb-bigquery-project.computer_vision.traffic_patterns`
WHERE 
    DATE(time) = CURRENT_DATE()
GROUP BY 
    hour
ORDER BY 
    hour