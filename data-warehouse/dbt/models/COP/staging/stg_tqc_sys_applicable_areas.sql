-- source: COP.tq_crm.tqc_sys_applicable_areas  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'SAA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SAA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'saa_code')) AS saa_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SAA_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SAA_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'saa_sys_code')) AS saa_sys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SAA_DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'SAA_DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'saa_description')) AS saa_description,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SAA_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SAA_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'saa_org_code')) AS saa_org_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_sys_applicable_areas'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
