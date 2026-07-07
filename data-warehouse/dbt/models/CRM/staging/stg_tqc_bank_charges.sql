-- source: CRM.tq_crm.tqc_bank_charges  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bcr_code')  AS bcr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bcr_bnk_code') AS bcr_bnk_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bcr_rate')  AS bcr_rate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bcr_date_from') AS bcr_date_from,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bcr_date_to') AS bcr_date_to,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bcr_rate_type') AS bcr_rate_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bcr_pro_code') AS bcr_pro_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bcr_sys_code') AS bcr_sys_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bcr_pro_name') AS bcr_pro_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_bank_charges'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
