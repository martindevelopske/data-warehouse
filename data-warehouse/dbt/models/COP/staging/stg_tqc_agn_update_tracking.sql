-- source: COP.tq_crm.tqc_agn_update_tracking  topic: COP_tq_crm_medium
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'AUT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AUT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'aut_code')) AS aut_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AUT_UPDATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'AUT_UPDATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'aut_updated_by')) AS aut_updated_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AUT_FIELDS_UPDATED'), JSONExtractString(if(op = 'd', before_data, after_data), 'AUT_FIELDS_UPDATED'), JSONExtractString(if(op = 'd', before_data, after_data), 'aut_fields_updated')) AS aut_fields_updated,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AUT_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'AUT_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'aut_date')) AS aut_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AUT_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AUT_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'aut_agn_code')) AS aut_agn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AUT_PREV_DATA'), JSONExtractString(if(op = 'd', before_data, after_data), 'AUT_PREV_DATA'), JSONExtractString(if(op = 'd', before_data, after_data), 'aut_prev_data')) AS aut_prev_data,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AUT_UPDATED_DATA'), JSONExtractString(if(op = 'd', before_data, after_data), 'AUT_UPDATED_DATA'), JSONExtractString(if(op = 'd', before_data, after_data), 'aut_updated_data')) AS aut_updated_data,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AUT_AGN_CODE_BKP'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AUT_AGN_CODE_BKP'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'aut_agn_code_bkp')) AS aut_agn_code_bkp,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_medium
WHERE lower(source_table) = 'tqc_agn_update_tracking'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
