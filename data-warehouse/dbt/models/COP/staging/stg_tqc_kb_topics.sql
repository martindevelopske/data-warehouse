-- source: COP.tq_crm.tqc_kb_topics  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'TKBT_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TKBT_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tkbt_id')) AS tkbt_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TKBT_ORDER'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TKBT_ORDER'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tkbt_order')) AS tkbt_order,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TKBT_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'TKBT_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'tkbt_sht_desc')) AS tkbt_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TKBT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'TKBT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'tkbt_desc')) AS tkbt_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TKBT_PARENT_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TKBT_PARENT_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tkbt_parent_id')) AS tkbt_parent_id,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_kb_topics'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
