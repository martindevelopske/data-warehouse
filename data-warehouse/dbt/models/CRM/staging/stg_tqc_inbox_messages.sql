-- source: CRM.tq_crm.tqc_inbox_messages  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ibx_code')  AS ibx_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ibx_sys_code') AS ibx_sys_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ibx_sys_module') AS ibx_sys_module,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ibx_tel_no') AS ibx_tel_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ibx_msg')  AS ibx_msg,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ibx_status') AS ibx_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ibx_date') AS ibx_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ibx_asgnd_date') AS ibx_asgnd_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ibx_msg_replied') AS ibx_msg_replied,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ibx_usr_informd') AS ibx_usr_informd,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ibx_asgnd_to') AS ibx_asgnd_to,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_inbox_messages'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
