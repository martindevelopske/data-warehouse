-- source: CRM.tq_crm.tqc_sms_messages_backup2023  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sms_code')  AS sms_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sms_sys_code') AS sms_sys_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sms_sys_module') AS sms_sys_module,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sms_clnt_code') AS sms_clnt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sms_agn_code') AS sms_agn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sms_pol_code') AS sms_pol_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sms_pol_no') AS sms_pol_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sms_clm_no') AS sms_clm_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sms_tel_no') AS sms_tel_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sms_msg')  AS sms_msg,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sms_status') AS sms_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sms_prepared_by') AS sms_prepared_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sms_prepared_date') AS sms_prepared_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sms_send_date') AS sms_send_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sms_quot_code') AS sms_quot_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sms_quot_no') AS sms_quot_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sms_usr_code') AS sms_usr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sms_sent_response') AS sms_sent_response,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sms_type') AS sms_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sms_prp_code') AS sms_prp_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_sms_messages_backup2023'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
