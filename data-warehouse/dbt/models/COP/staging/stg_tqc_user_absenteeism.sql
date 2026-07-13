-- source: COP.tq_crm.tqc_user_absenteeism  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'TQUA_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TQUA_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tqua_id')) AS tqua_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TQUA_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TQUA_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tqua_usr_code')) AS tqua_usr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TQUA_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'TQUA_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'tqua_wef')) AS tqua_wef,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TQUA_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'TQUA_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'tqua_wet')) AS tqua_wet,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TQUA_REASON'), JSONExtractString(if(op = 'd', before_data, after_data), 'TQUA_REASON'), JSONExtractString(if(op = 'd', before_data, after_data), 'tqua_reason')) AS tqua_reason,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TQUA_STD_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TQUA_STD_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tqua_std_usr_code')) AS tqua_std_usr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_user_absenteeism'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
