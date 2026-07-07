-- source: CRM.tq_crm.tqc_alert_types  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'alrt_code') AS alrt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'alrt_type') AS alrt_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'alrt_sys_code') AS alrt_sys_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'alrt_email') AS alrt_email,
  JSONExtractString(if(op = 'd', before_data, after_data), 'alrt_sms') AS alrt_sms,
  JSONExtractString(if(op = 'd', before_data, after_data), 'alrt_screen') AS alrt_screen,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'alrt_email_msgt_code') AS alrt_email_msgt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'alrt_sms_msgt_code') AS alrt_sms_msgt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'alrt_grp_usr_code') AS alrt_grp_usr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'alrt_norm_auto') AS alrt_norm_auto,
  JSONExtractString(if(op = 'd', before_data, after_data), 'alrt_check_alert') AS alrt_check_alert,
  JSONExtractString(if(op = 'd', before_data, after_data), 'alrt_sht_desc') AS alrt_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'alrt_msgt_code') AS alrt_msgt_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_alert_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
