-- source: CRM.tq_crm.tqc_activity_types  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'acty_code') AS acty_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'acty_sys_code') AS acty_sys_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'acty_desc') AS acty_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_activity_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
