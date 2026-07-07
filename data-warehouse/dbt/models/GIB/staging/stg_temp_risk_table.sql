-- source: GIB.tq_gis.temp_risk_table  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'reg_no')   AS reg_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'reg_description') AS reg_description,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'reg_si')    AS reg_si,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'temp_risk_table'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
