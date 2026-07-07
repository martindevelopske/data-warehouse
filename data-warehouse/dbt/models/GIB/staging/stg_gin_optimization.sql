-- source: GIB.tq_gis.gin_optimization  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'opt_id')    AS opt_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'opt_policy_no') AS opt_policy_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'opt_batch_no') AS opt_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'opt_endr_no') AS opt_endr_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'opt_clm_no') AS opt_clm_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'opt_duration') AS opt_duration,
  JSONExtractString(if(op = 'd', before_data, after_data), 'opt_date') AS opt_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_optimization'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
