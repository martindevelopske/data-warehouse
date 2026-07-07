-- source: CRM.tq_crm.tqc_holidays_definitions  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'thd_desc') AS thd_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'thd_day')   AS thd_day,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'thd_mon')   AS thd_mon,
  JSONExtractString(if(op = 'd', before_data, after_data), 'thd_status') AS thd_status,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'thd_cou_code') AS thd_cou_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'thd_code')  AS thd_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_holidays_definitions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
