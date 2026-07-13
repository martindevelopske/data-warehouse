-- source: COP.tq_crm.tqc_payment_modes  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'PMOD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'PMOD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'pmod_code')) AS pmod_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PMOD_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'PMOD_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'pmod_sht_desc')) AS pmod_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PMOD_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'PMOD_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'pmod_desc')) AS pmod_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PMOD_NARATION'), JSONExtractString(if(op = 'd', before_data, after_data), 'PMOD_NARATION'), JSONExtractString(if(op = 'd', before_data, after_data), 'pmod_naration')) AS pmod_naration,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PMOD_DEFAULT'), JSONExtractString(if(op = 'd', before_data, after_data), 'PMOD_DEFAULT'), JSONExtractString(if(op = 'd', before_data, after_data), 'pmod_default')) AS pmod_default,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PMOD_DISPLAY_GIS'), JSONExtractString(if(op = 'd', before_data, after_data), 'PMOD_DISPLAY_GIS'), JSONExtractString(if(op = 'd', before_data, after_data), 'pmod_display_gis')) AS pmod_display_gis,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PMOD_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'PMOD_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'pmod_created_by')) AS pmod_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PMOD_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'PMOD_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'pmod_created_date')) AS pmod_created_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PMOD_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'PMOD_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'pmod_modified_by')) AS pmod_modified_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PMOD_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'PMOD_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'pmod_modified_date')) AS pmod_modified_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PMOD_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'PMOD_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'pmod_org_code')) AS pmod_org_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_payment_modes'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
