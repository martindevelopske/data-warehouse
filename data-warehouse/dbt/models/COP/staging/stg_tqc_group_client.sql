-- source: COP.tq_crm.tqc_group_client  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'GRP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'GRP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'grp_code')) AS grp_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'GRP_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'GRP_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'grp_name')) AS grp_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'GRP_MINIMUM'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'GRP_MINIMUM'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'grp_minimum')) AS grp_minimum,
  if(JSONHas(if(op = 'd', before_data, after_data), 'GRP_MAXIMUM'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'GRP_MAXIMUM'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'grp_maximum')) AS grp_maximum,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_group_client'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
