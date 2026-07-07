-- source: CRM.tq_crm.tqc_user_sub_divisions  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ussd_code') AS ussd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ussd_sdiv_code') AS ussd_sdiv_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ussd_usd_code') AS ussd_usd_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ussd_default') AS ussd_default,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_user_sub_divisions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
