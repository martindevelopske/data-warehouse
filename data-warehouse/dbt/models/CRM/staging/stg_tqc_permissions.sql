-- source: CRM.tq_crm.tqc_permissions  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'permissions_code') AS permissions_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'permissions_grouping') AS permissions_grouping,
  JSONExtractString(if(op = 'd', before_data, after_data), 'permissions_name') AS permissions_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_permissions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
