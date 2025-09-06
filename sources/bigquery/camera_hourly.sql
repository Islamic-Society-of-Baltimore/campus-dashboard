-- 48-hour hourly traffic comparison by camera
SELECT 
    TIMESTAMP_TRUNC(time, HOUR) as hour,
    CASE 
        WHEN rtsp_url LIKE '%192.168.10.207%' THEN 'Main Entrance'
        WHEN rtsp_url LIKE '%192.168.10.206%' THEN 'East Wing'
        WHEN rtsp_url LIKE '%192.168.10.202%' THEN 'West Wing'
        WHEN rtsp_url LIKE '%192.168.10.74%' THEN 'Parking Lot'
        ELSE 'Unknown'
    END as location,
    AVG(max_people_detected) as avg_people
FROM 
    `isb-bigquery-project.computer_vision.traffic_patterns`
WHERE 
    time >= TIMESTAMP_SUB(CURRENT_TIMESTAMP(), INTERVAL 48 HOUR)
GROUP BY 
    hour, location
ORDER BY 
    hour DESC