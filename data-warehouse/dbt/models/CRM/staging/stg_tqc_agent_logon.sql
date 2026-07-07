-- source: CRM.tq_crm.tqc_agent_logon  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agnl_session_code') AS agnl_session_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agnl_agn_code') AS agnl_agn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agnl_accc_code') AS agnl_accc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agnl_sys_code') AS agnl_sys_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_logon_dt') AS agnl_logon_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_logout_dt') AS agnl_logout_dt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_agent_logon'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
