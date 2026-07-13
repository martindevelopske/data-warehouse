-- source: COP.tq_crm.tqc_org_rating_starndards  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'ORS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ORS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ors_code')) AS ors_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ORS_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'ORS_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'ors_desc')) AS ors_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ORS_RORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ORS_RORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ors_rorg_code')) AS ors_rorg_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_org_rating_starndards'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
