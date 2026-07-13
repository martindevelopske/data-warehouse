-- source: COP.tq_crm.tqc_client_systems  topic: COP_tq_crm_high
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'CSYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CSYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'csys_code')) AS csys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CSYS_CLNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CSYS_CLNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'csys_clnt_code')) AS csys_clnt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CSYS_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CSYS_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'csys_sys_code')) AS csys_sys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CSYS_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'CSYS_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'csys_wef')) AS csys_wef,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CSYS_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'CSYS_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'csys_wet')) AS csys_wet,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_high
WHERE lower(source_table) = 'tqc_client_systems'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
