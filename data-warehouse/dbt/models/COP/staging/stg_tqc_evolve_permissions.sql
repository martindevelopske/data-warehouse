-- source: COP.tq_crm.tqc_evolve_permissions  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'EP_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'EP_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ep_id')) AS ep_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EP_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'EP_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'ep_sht_desc')) AS ep_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EP_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'EP_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'ep_desc')) AS ep_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EP_PARENT_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'EP_PARENT_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ep_parent_id')) AS ep_parent_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EP_IS_SENSITIVE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'EP_IS_SENSITIVE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ep_is_sensitive')) AS ep_is_sensitive,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EP_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'EP_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'ep_created_by')) AS ep_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EP_CREATED_AT'), JSONExtractString(if(op = 'd', before_data, after_data), 'EP_CREATED_AT'), JSONExtractString(if(op = 'd', before_data, after_data), 'ep_created_at')) AS ep_created_at,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EP_UPDATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'EP_UPDATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'ep_updated_by')) AS ep_updated_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EP_UPDATED_AT'), JSONExtractString(if(op = 'd', before_data, after_data), 'EP_UPDATED_AT'), JSONExtractString(if(op = 'd', before_data, after_data), 'ep_updated_at')) AS ep_updated_at,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_evolve_permissions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
