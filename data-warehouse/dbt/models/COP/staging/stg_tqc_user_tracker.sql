-- source: COP.tq_crm.tqc_user_tracker  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'TRACKER_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TRACKER_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tracker_id')) AS tracker_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USERNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'USERNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'username')) AS username,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TIME'), JSONExtractString(if(op = 'd', before_data, after_data), 'TIME'), JSONExtractString(if(op = 'd', before_data, after_data), 'time')) AS time,
  if(JSONHas(if(op = 'd', before_data, after_data), 'UPDATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'UPDATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'updated_by')) AS updated_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DB_USER'), JSONExtractString(if(op = 'd', before_data, after_data), 'DB_USER'), JSONExtractString(if(op = 'd', before_data, after_data), 'db_user')) AS db_user,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CURRENT_SCHEMA'), JSONExtractString(if(op = 'd', before_data, after_data), 'CURRENT_SCHEMA'), JSONExtractString(if(op = 'd', before_data, after_data), 'current_schema')) AS current_schema,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OS_USER'), JSONExtractString(if(op = 'd', before_data, after_data), 'OS_USER'), JSONExtractString(if(op = 'd', before_data, after_data), 'os_user')) AS os_user,
  if(JSONHas(if(op = 'd', before_data, after_data), 'HOST'), JSONExtractString(if(op = 'd', before_data, after_data), 'HOST'), JSONExtractString(if(op = 'd', before_data, after_data), 'host')) AS host,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MODULE'), JSONExtractString(if(op = 'd', before_data, after_data), 'MODULE'), JSONExtractString(if(op = 'd', before_data, after_data), 'module')) AS module,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_user_tracker'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
