-- source: CRM.tq_crm.tqc_user_absenteeism  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tqua_id')   AS tqua_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tqua_usr_code') AS tqua_usr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tqua_wef') AS tqua_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tqua_wet') AS tqua_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tqua_reason') AS tqua_reason,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tqua_std_usr_code') AS tqua_std_usr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_user_absenteeism'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
