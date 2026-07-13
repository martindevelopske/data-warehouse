-- source: COP.tq_crm.tqc_occupations  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'OCC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'OCC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'occ_code')) AS occ_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OCC_SEC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'OCC_SEC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'occ_sec_code')) AS occ_sec_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OCC_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'OCC_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'occ_sht_desc')) AS occ_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OCC_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'OCC_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'occ_name')) AS occ_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OCC_FETCHED_FROM_AIMS'), JSONExtractString(if(op = 'd', before_data, after_data), 'OCC_FETCHED_FROM_AIMS'), JSONExtractString(if(op = 'd', before_data, after_data), 'occ_fetched_from_aims')) AS occ_fetched_from_aims,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OCC_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'OCC_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'occ_created_by')) AS occ_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OCC_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'OCC_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'occ_created_date')) AS occ_created_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OCC_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'OCC_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'occ_modified_by')) AS occ_modified_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OCC_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'OCC_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'occ_modified_date')) AS occ_modified_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OCC_WEF_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'OCC_WEF_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'occ_wef_date')) AS occ_wef_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OCC_WET_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'OCC_WET_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'occ_wet_date')) AS occ_wet_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CRT_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CRT_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'crt_org_code')) AS crt_org_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OCC_ORG_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'OCC_ORG_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'occ_org_code')) AS occ_org_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_occupations'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
