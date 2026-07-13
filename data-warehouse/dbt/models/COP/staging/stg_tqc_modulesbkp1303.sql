-- source: COP.tq_crm.tqc_modulesbkp1303  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'MOD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'MOD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'mod_code')) AS mod_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MOD_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'MOD_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'mod_id')) AS mod_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MOD_LABEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'MOD_LABEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'mod_label')) AS mod_label,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MOD_LABEL_JSON'), JSONExtractString(if(op = 'd', before_data, after_data), 'MOD_LABEL_JSON'), JSONExtractString(if(op = 'd', before_data, after_data), 'mod_label_json')) AS mod_label_json,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MOD_IS_VISIBLE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'MOD_IS_VISIBLE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'mod_is_visible')) AS mod_is_visible,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MOD_ORDER'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'MOD_ORDER'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'mod_order')) AS mod_order,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_modulesbkp1303'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
