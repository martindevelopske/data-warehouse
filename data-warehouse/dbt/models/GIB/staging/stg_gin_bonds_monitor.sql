-- source: GIB.tq_gis.gin_bonds_monitor  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bm_code')   AS bm_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bm_monitored_by') AS bm_monitored_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bm_monitored_from') AS bm_monitored_from,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bm_policy_no') AS bm_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bm_frequency') AS bm_frequency,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bm_batch_no') AS bm_batch_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_bonds_monitor'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
