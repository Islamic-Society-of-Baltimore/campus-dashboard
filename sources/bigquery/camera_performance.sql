-- Camera performance metrics for last 24 hours
SELECT 
    rtsp_url,
    CASE 
        WHEN rtsp_url LIKE '%192.168.10.207%' THEN 'Camera 1 - Main Entrance'
        WHEN rtsp_url LIKE '%192.168.10.206%' THEN 'Camera 2 - East Wing'
        WHEN rtsp_url LIKE '%192.168.10.202%' THEN 'Camera 3 - West Wing'
        WHEN rtsp_url LIKE '%192.168.10.74%' THEN 'Camera 4 - Parking Lot'
        ELSE 'Unknown Camera'
    END as camera_name,
    COUNT(*) as total_readings,
    AVG(max_people_detected) as avg_people,
    MAX(max_people_detected) as max_people,
    MIN(time) as first_reading,
    MAX(time) as last_reading,
    TIMESTAMP_DIFF(CURRENT_TIMESTAMP(), MAX(time), MINUTE) as minutes_since_last
FROM 
    `isb-bigquery-project.computer_vision.traffic_patterns`
WHERE 
    time >= TIMESTAMP_SUB(CURRENT_TIMESTAMP(), INTERVAL 24 HOUR)
GROUP BY 
    rtsp_url
ORDER BY 
    camera_name