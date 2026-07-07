-- source: CRM.tq_crm.tqc_user_attached_accounts  topic: CRM_tq_crm_low
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'uaa_code')  AS uaa_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'uaa_grpt_usr_code') AS uaa_grpt_usr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'uaa_acc_code') AS uaa_acc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'uaa_usr_code') AS uaa_usr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_low
WHERE source_table = 'tqc_user_attached_accounts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
