-- source: GIB.tq_gis.gin_agn_update_tracking  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'aut_code')  AS aut_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aut_updated_by') AS aut_updated_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aut_fields_updated') AS aut_fields_updated,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aut_date') AS aut_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'aut_agn_code') AS aut_agn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aut_prev_data') AS aut_prev_data,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aut_updated_data') AS aut_updated_data,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_agn_update_tracking'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
