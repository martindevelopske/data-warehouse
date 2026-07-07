-- source: GIB.tq_gis.gin_trans_type  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'trans_code') AS trans_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trans_desc') AS trans_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trans_type') AS trans_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trans_category') AS trans_category,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_trans_type'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
