-- source: CRM.tq_crm.tqc_web_product_categories  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'twpc_code') AS twpc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'twpc_sys_code') AS twpc_sys_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'twpc_name') AS twpc_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'twpc_description') AS twpc_description,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_web_product_categories'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
