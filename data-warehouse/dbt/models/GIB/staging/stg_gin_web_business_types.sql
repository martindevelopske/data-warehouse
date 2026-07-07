-- source: GIB.tq_gis.gin_web_business_types  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bt_code')   AS bt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bt_name')  AS bt_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bt_excluded') AS bt_excluded,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_business_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
