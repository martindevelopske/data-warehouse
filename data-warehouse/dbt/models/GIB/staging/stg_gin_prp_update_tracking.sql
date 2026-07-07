-- source: GIB.tq_gis.gin_prp_update_tracking  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'put_code')  AS put_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'put_updated_by') AS put_updated_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'put_fields_updated') AS put_fields_updated,
  JSONExtractString(if(op = 'd', before_data, after_data), 'put_date') AS put_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'put_prp_code') AS put_prp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'put_prev_data') AS put_prev_data,
  JSONExtractString(if(op = 'd', before_data, after_data), 'put_updated_data') AS put_updated_data,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_prp_update_tracking'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
