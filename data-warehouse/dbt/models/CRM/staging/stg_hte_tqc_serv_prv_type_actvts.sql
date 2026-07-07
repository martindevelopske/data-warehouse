-- source: CRM.tq_crm.hte_tqc_serv_prv_type_actvts  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spta_code') AS spta_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spta_email_msgt_code') AS spta_email_msgt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spta_report_days') AS spta_report_days,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spta_sms_msgt_code') AS spta_sms_msgt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spta_spt_code') AS spta_spt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spta_desc') AS spta_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spta_send_email_default') AS spta_send_email_default,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spta_send_msg_default') AS spta_send_msg_default,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spta_sht_desc') AS spta_sht_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'hte_tqc_serv_prv_type_actvts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
