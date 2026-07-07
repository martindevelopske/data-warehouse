-- source: GIB.tq_gis.gin_gis_errors  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gerror_code') AS gerror_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gerror_module') AS gerror_module,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gerror_object') AS gerror_object,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gerror_desc') AS gerror_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_gis_errors'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
