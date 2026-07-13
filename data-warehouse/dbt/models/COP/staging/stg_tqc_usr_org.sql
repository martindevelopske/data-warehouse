-- source: COP.tq_crm.tqc_usr_org  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'UORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'UORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'uorg_code')) AS uorg_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'UORG_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'UORG_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'uorg_org_code')) AS uorg_org_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'UORG_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'UORG_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'uorg_usr_code')) AS uorg_usr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'UORG_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'UORG_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'uorg_wef')) AS uorg_wef,
  if(JSONHas(if(op = 'd', before_data, after_data), 'UORG_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'UORG_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'uorg_wet')) AS uorg_wet,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_usr_org'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
