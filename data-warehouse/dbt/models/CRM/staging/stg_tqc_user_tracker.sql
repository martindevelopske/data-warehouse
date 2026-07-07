-- source: CRM.tq_crm.tqc_user_tracker  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tracker_id') AS tracker_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'username') AS username,
  JSONExtractString(if(op = 'd', before_data, after_data), 'time')     AS time,
  JSONExtractString(if(op = 'd', before_data, after_data), 'updated_by') AS updated_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'db_user')  AS db_user,
  JSONExtractString(if(op = 'd', before_data, after_data), 'current_schema') AS current_schema,
  JSONExtractString(if(op = 'd', before_data, after_data), 'os_user')  AS os_user,
  JSONExtractString(if(op = 'd', before_data, after_data), 'host')     AS host,
  JSONExtractString(if(op = 'd', before_data, after_data), 'module')   AS module,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_user_tracker'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
