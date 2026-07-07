-- source: GIB.tq_gis.gin_web_packaging  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'code')      AS code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'trans_code') AS trans_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'description') AS description,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sht_desc') AS sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'loading_factor') AS loading_factor,
  JSONExtractString(if(op = 'd', before_data, after_data), 'loading_application') AS loading_application,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_packaging'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
