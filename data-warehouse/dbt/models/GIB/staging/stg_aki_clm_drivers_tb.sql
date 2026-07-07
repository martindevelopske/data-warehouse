-- source: GIB.tq_gis.aki_clm_drivers_tb  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'driver_name') AS driver_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'telephone') AS telephone,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pin')      AS pin,
  JSONExtractString(if(op = 'd', before_data, after_data), 'driving_license_no') AS driving_license_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'driver_dob') AS driver_dob,
  JSONExtractString(if(op = 'd', before_data, after_data), 'drivers_dl_date') AS drivers_dl_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'id_no')    AS id_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'driver_gender') AS driver_gender,
  JSONExtractString(if(op = 'd', before_data, after_data), 'occupation') AS occupation,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'aki_clm_drivers_tb'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
