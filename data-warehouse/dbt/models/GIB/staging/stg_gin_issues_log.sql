-- source: GIB.tq_gis.gin_issues_log  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ilog_code') AS ilog_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ilog_ist_code') AS ilog_ist_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ilog_user') AS ilog_user,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ilog_status') AS ilog_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ilog_date') AS ilog_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ilog_remark') AS ilog_remark,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_issues_log'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
