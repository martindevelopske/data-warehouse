-- source: GIB.tq_gis.gin_running_jobs  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rj_code')   AS rj_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rj_desc')  AS rj_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rj_ref_no') AS rj_ref_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rj_other_ref') AS rj_other_ref,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rj_start_from') AS rj_start_from,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rj_end_at') AS rj_end_at,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rj_user')  AS rj_user,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rj_log_id') AS rj_log_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rj_index')  AS rj_index,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_running_jobs'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
