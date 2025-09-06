-- Daily trends for the past 30 days
SELECT 
    DATE(time) as date,
    COUNT(*) as total_entries,
    SUM(max_people_detected) as total_people,
    AVG(max_people_detected) as avg_people_per_reading,
    MAX(max_people_detected) as peak_people,
    COUNT(DISTINCT rtsp_url) as cameras_active,
    SUM(max_backpacks_detected) as total_backpacks
FROM 
    `isb-bigquery-project.computer_vision.traffic_patterns`
WHERE 
    time >= TIMESTAMP_SUB(CURRENT_TIMESTAMP(), INTERVAL 30 DAY)
GROUP BY 
    date
ORDER BY 
    date DESC