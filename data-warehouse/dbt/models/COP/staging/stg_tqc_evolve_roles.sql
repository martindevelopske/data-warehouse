-- source: COP.tq_crm.tqc_evolve_roles  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'ER_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ER_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'er_id')) AS er_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ER_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'ER_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'er_name')) AS er_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ER_DEP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ER_DEP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'er_dep_code')) AS er_dep_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ER_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'ER_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'er_status')) AS er_status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ER_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'ER_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'er_desc')) AS er_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ER_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'ER_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'er_created_by')) AS er_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ER_CREATED_AT'), JSONExtractString(if(op = 'd', before_data, after_data), 'ER_CREATED_AT'), JSONExtractString(if(op = 'd', before_data, after_data), 'er_created_at')) AS er_created_at,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ER_UPDATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'ER_UPDATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'er_updated_by')) AS er_updated_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ER_UPDATED_AT'), JSONExtractString(if(op = 'd', before_data, after_data), 'ER_UPDATED_AT'), JSONExtractString(if(op = 'd', before_data, after_data), 'er_updated_at')) AS er_updated_at,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ER_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ER_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'er_type')) AS er_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ER_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'ER_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'er_sht_desc')) AS er_sht_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_evolve_roles'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
