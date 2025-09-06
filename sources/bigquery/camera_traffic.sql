-- Recent traffic by camera with 5-minute aggregation
SELECT 
    TIMESTAMP_TRUNC(time, MINUTE) as timestamp,
    rtsp_url as camera_id,
    CASE 
        WHEN rtsp_url LIKE '%192.168.10.207%' THEN 'Camera 1 - Main Entrance'
        WHEN rtsp_url LIKE '%192.168.10.206%' THEN 'Camera 2 - East Wing'
        WHEN rtsp_url LIKE '%192.168.10.202%' THEN 'Camera 3 - West Wing'
        WHEN rtsp_url LIKE '%192.168.10.74%' THEN 'Camera 4 - Parking Lot'
        ELSE 'Unknown Camera'
    END as camera_location,
    MAX(max_people_detected) as people_count,
    MAX(max_backpacks_detected) as backpack_count
FROM 
    `isb-bigquery-project.computer_vision.traffic_patterns`
WHERE 
    time >= TIMESTAMP_SUB(CURRENT_TIMESTAMP(), INTERVAL 24 HOUR)
GROUP BY 
    timestamp, camera_id
ORDER BY 
    timestamp DESC