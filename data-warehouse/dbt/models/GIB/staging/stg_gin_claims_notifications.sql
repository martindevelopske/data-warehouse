-- source: GIB.tq_gis.gin_claims_notifications  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gcn_code')  AS gcn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcn_status') AS gcn_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcn_processed_date') AS gcn_processed_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcn_time') AS gcn_time,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcn_risk_code') AS gcn_risk_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gcn_latitude') AS gcn_latitude,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gcn_longitude') AS gcn_longitude,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcn_postal_code') AS gcn_postal_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcn_town') AS gcn_town,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcn_road') AS gcn_road,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcn_road_no') AS gcn_road_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcn_risk_id') AS gcn_risk_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcn_risk_description') AS gcn_risk_description,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcn_risk_make') AS gcn_risk_make,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcn_risk_model') AS gcn_risk_model,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcn_impact_zones') AS gcn_impact_zones,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gcn_maximum_force') AS gcn_maximum_force,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gcn_magnitude') AS gcn_magnitude,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gcn_angle') AS gcn_angle,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcn_severity') AS gcn_severity,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcn_direction') AS gcn_direction,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gcn_longitude_before') AS gcn_longitude_before,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcn_time_before') AS gcn_time_before,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gcn_latitude_before') AS gcn_latitude_before,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gcn_direction_before') AS gcn_direction_before,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcn_time_after') AS gcn_time_after,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gcn_latitude_after') AS gcn_latitude_after,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gcn_longitude_after') AS gcn_longitude_after,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gcn_direction_after') AS gcn_direction_after,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcn_data_report') AS gcn_data_report,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_claims_notifications'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
