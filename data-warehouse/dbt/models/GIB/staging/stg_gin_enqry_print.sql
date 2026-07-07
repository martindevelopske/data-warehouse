-- source: GIB.tq_gis.gin_enqry_print  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gep_pol_batch_no') AS gep_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gep_user') AS gep_user,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gep_user_name') AS gep_user_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_enqry_print'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
