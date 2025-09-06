-- Current day statistics
SELECT 
    COUNT(*) as total_entries_today,
    SUM(max_people_detected) as total_people_today,
    MAX(max_people_detected) as peak_people_today,
    AVG(max_people_detected) as avg_people_today,
    COUNT(DISTINCT rtsp_url) as active_cameras
FROM 
    `isb-bigquery-project.computer_vision.traffic_patterns`
WHERE 
    DATE(time) = CURRENT_DATE()