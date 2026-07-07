-- source: GIB.tq_gis.gin_temp_policies  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'policy_no') AS policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vehicle')  AS vehicle,
  JSONExtractString(if(op = 'd', before_data, after_data), 'reg_no')   AS reg_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'chassis')  AS chassis,
  JSONExtractString(if(op = 'd', before_data, after_data), 'risk_wef_dt') AS risk_wef_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'risk_wet_dt') AS risk_wet_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'comments') AS comments,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_temp_policies'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
