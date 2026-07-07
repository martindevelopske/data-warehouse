-- source: CRM.tq_crm.tqc_custom_alert  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'tca_date') AS tca_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tca_name') AS tca_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tca_sht_desc') AS tca_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tca_sys_code') AS tca_sys_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tca_email') AS tca_email,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tca_sms')  AS tca_sms,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tca_email_msgt_code') AS tca_email_msgt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tca_sms_msgt_code') AS tca_sms_msgt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tca_check_alert') AS tca_check_alert,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tca_msgt_code') AS tca_msgt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tca_alrt_code') AS tca_alrt_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_custom_alert'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
