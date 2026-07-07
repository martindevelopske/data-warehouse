-- source: CRM.tq_crm.tqc_user_divisions  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usd_code')  AS usd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usd_usr_code') AS usd_usr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usd_div_code') AS usd_div_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usd_default') AS usd_default,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_user_divisions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
