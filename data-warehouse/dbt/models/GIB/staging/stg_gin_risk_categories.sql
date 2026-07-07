-- source: GIB.tq_gis.gin_risk_categories  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rc_code')   AS rc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rc_sht_desc') AS rc_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rc_desc')  AS rc_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rc_business_nature') AS rc_business_nature,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_risk_categories'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
