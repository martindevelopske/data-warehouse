-- source: COP.tq_crm.tqc_users_prev_posts  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'USRPP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USRPP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'usrpp_code')) AS usrpp_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USRPP_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USRPP_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'usrpp_sys_code')) AS usrpp_sys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USRPP_SPOST_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USRPP_SPOST_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'usrpp_spost_code')) AS usrpp_spost_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USRPP_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'USRPP_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'usrpp_wef')) AS usrpp_wef,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USRPP_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'USRPP_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'usrpp_wet')) AS usrpp_wet,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_users_prev_posts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
