-- source: GIB.tq_gis.hte_gin_sequence_variables  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sqv_code')  AS sqv_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sqv_key')  AS sqv_key,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sqv_processid') AS sqv_processid,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sqv_value') AS sqv_value,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'hte_gin_sequence_variables'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
