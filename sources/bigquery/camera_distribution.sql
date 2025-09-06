-- Today's traffic distribution by camera location
SELECT 
    CASE 
        WHEN rtsp_url LIKE '%192.168.10.207%' THEN 'Main Entrance'
        WHEN rtsp_url LIKE '%192.168.10.206%' THEN 'East Wing'
        WHEN rtsp_url LIKE '%192.168.10.202%' THEN 'West Wing'
        WHEN rtsp_url LIKE '%192.168.10.74%' THEN 'Parking Lot'
        ELSE 'Unknown'
    END as location,
    SUM(max_people_detected) as total_traffic
FROM 
    `isb-bigquery-project.computer_vision.traffic_patterns`
WHERE 
    DATE(time) = CURRENT_DATE()
GROUP BY 
    location