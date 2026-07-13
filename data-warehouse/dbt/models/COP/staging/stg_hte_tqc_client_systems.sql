-- source: COP.tq_crm.hte_tqc_client_systems  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')) AS rn_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CSYS_CLNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CSYS_CLNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'csys_clnt_code')) AS csys_clnt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CSYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CSYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'csys_code')) AS csys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CSYS_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CSYS_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'csys_created_date')) AS csys_created_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CSYS_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CSYS_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'csys_modified_date')) AS csys_modified_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CSYS_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CSYS_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'csys_sys_code')) AS csys_sys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CSYS_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'CSYS_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'csys_wef')) AS csys_wef,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CSYS_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'CSYS_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'csys_wet')) AS csys_wet,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CSYS_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'CSYS_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'csys_created_by')) AS csys_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CSYS_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'CSYS_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'csys_modified_by')) AS csys_modified_by,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'hte_tqc_client_systems'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
