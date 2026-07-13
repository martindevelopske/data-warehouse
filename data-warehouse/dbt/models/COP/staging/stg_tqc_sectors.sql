-- source: COP.tq_crm.tqc_sectors  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'SEC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SEC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sec_code')) AS sec_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SEC_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'SEC_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'sec_sht_desc')) AS sec_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SEC_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'SEC_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'sec_name')) AS sec_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SEC_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'SEC_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'sec_created_by')) AS sec_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SEC_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SEC_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'sec_created_date')) AS sec_created_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SEC_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'SEC_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'sec_modified_by')) AS sec_modified_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SEC_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SEC_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'sec_modified_date')) AS sec_modified_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SEC_WEF_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SEC_WEF_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'sec_wef_date')) AS sec_wef_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SEC_WET_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SEC_WET_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'sec_wet_date')) AS sec_wet_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SEC_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SEC_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sec_org_code')) AS sec_org_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_sectors'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
