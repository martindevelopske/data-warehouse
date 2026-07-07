-- source: CRM.tq_crm.tqc_qrtz_calendars  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'sched_name') AS sched_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'calendar_name') AS calendar_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'calendar') AS calendar,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_qrtz_calendars'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
