-- source: CRM.tq_crm.tqc_group_category_accounts  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gtacc_code') AS gtacc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gtacc_grpt_usr_code') AS gtacc_grpt_usr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gtacc_acc_code') AS gtacc_acc_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_group_category_accounts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
