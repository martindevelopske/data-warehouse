-- source: COP.tq_crm.tqc_inbox_messages  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'IBX_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'IBX_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ibx_code')) AS ibx_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'IBX_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'IBX_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ibx_sys_code')) AS ibx_sys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'IBX_SYS_MODULE'), JSONExtractString(if(op = 'd', before_data, after_data), 'IBX_SYS_MODULE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ibx_sys_module')) AS ibx_sys_module,
  if(JSONHas(if(op = 'd', before_data, after_data), 'IBX_TEL_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'IBX_TEL_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'ibx_tel_no')) AS ibx_tel_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'IBX_MSG'), JSONExtractString(if(op = 'd', before_data, after_data), 'IBX_MSG'), JSONExtractString(if(op = 'd', before_data, after_data), 'ibx_msg')) AS ibx_msg,
  if(JSONHas(if(op = 'd', before_data, after_data), 'IBX_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'IBX_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'ibx_status')) AS ibx_status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'IBX_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'IBX_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ibx_date')) AS ibx_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'IBX_ASGND_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'IBX_ASGND_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ibx_asgnd_date')) AS ibx_asgnd_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'IBX_MSG_REPLIED'), JSONExtractString(if(op = 'd', before_data, after_data), 'IBX_MSG_REPLIED'), JSONExtractString(if(op = 'd', before_data, after_data), 'ibx_msg_replied')) AS ibx_msg_replied,
  if(JSONHas(if(op = 'd', before_data, after_data), 'IBX_USR_INFORMD'), JSONExtractString(if(op = 'd', before_data, after_data), 'IBX_USR_INFORMD'), JSONExtractString(if(op = 'd', before_data, after_data), 'ibx_usr_informd')) AS ibx_usr_informd,
  if(JSONHas(if(op = 'd', before_data, after_data), 'IBX_ASGND_TO'), JSONExtractString(if(op = 'd', before_data, after_data), 'IBX_ASGND_TO'), JSONExtractString(if(op = 'd', before_data, after_data), 'ibx_asgnd_to')) AS ibx_asgnd_to,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_inbox_messages'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
