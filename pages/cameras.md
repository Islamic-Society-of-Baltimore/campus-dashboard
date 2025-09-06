---
title: Camera Details
---

```sql camera_performance
select * from bigquery.camera_performance
```

```sql camera_distribution  
select * from bigquery.camera_distribution
```

```sql camera_hourly
select * from bigquery.camera_hourly
```

# 📹 Individual Camera Analytics


## Camera Status Overview

<DataTable
    data={camera_performance}
    title="Camera Performance Metrics (Last 24 Hours)"
>
    <Column id=camera_name title="Camera"/>
    <Column id=total_readings title="Readings" fmt="#,##0"/>
    <Column id=avg_people title="Avg People" fmt="#,##0.1"/>
    <Column id=max_people title="Max People"/>
    <Column id=minutes_since_last title="Last Update (min ago)" contentType=colorscale colorScale="green-to-red"/>
</DataTable>

## Traffic Distribution by Camera


<BarChart
    data={camera_distribution}
    x=location
    y=total_traffic
    title="Today's Traffic Distribution by Location"
/>

## Individual Camera Trends


<LineChart
    data={camera_hourly}
    x=hour
    y=avg_people
    series=location
    title="48-Hour Camera Traffic Comparison"
    yAxisTitle="Average People Count"
/>