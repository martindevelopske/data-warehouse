-- source: COP.tq_crm.tqc_sector_occupations  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'OCC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'OCC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'occ_code')) AS occ_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OCC_SEC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'OCC_SEC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'occ_sec_code')) AS occ_sec_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OCC_SEC_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'OCC_SEC_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'occ_sec_created_by')) AS occ_sec_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OCC_SEC_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'OCC_SEC_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'occ_sec_created_date')) AS occ_sec_created_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OCC_SEC_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'OCC_SEC_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'occ_sec_modified_by')) AS occ_sec_modified_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OCC_SEC_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'OCC_SEC_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'occ_sec_modified_date')) AS occ_sec_modified_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OCC_SEC_WEF_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'OCC_SEC_WEF_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'occ_sec_wef_date')) AS occ_sec_wef_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OCC_SEC_WET_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'OCC_SEC_WET_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'occ_sec_wet_date')) AS occ_sec_wet_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SEC_ORG_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SEC_ORG_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'sec_org_code')) AS sec_org_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_sector_occupations'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
