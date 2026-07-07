-- source: GIB.tq_gis.gin_boquet_options  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bo_code')   AS bo_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bo_sht_desc') AS bo_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bo_desc')  AS bo_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bo_bind_code') AS bo_bind_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_boquet_options'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
