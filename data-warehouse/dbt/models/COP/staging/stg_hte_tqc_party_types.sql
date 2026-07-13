-- source: COP.tq_crm.hte_tqc_party_types  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')) AS rn_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'PT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'pt_code')) AS pt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PT_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'PT_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'pt_created_date')) AS pt_created_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PT_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'PT_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'pt_modified_date')) AS pt_modified_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PT_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'PT_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'pt_org_code')) AS pt_org_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PT_TYPE_LEVEL'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'PT_TYPE_LEVEL'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'pt_type_level')) AS pt_type_level,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PT_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'PT_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'pt_created_by')) AS pt_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PT_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'PT_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'pt_modified_by')) AS pt_modified_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PT_TYPE_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'PT_TYPE_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'pt_type_name')) AS pt_type_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PT_TYPE_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'PT_TYPE_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'pt_type_sht_desc')) AS pt_type_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PT_TYPE_VISIBLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'PT_TYPE_VISIBLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'pt_type_visible')) AS pt_type_visible,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'hte_tqc_party_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
