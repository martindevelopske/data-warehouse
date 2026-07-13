-- source: COP.tq_crm.tqc_sub_modulesbkp1303  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'SBM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SBM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sbm_code')) AS sbm_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SBM_MOD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SBM_MOD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sbm_mod_code')) AS sbm_mod_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SBM_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'SBM_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'sbm_id')) AS sbm_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SBM_LABEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'SBM_LABEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'sbm_label')) AS sbm_label,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SBM_LABEL_JSON'), JSONExtractString(if(op = 'd', before_data, after_data), 'SBM_LABEL_JSON'), JSONExtractString(if(op = 'd', before_data, after_data), 'sbm_label_json')) AS sbm_label_json,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SBM_IS_VISIBLE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SBM_IS_VISIBLE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sbm_is_visible')) AS sbm_is_visible,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SBM_ORDER'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SBM_ORDER'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sbm_order')) AS sbm_order,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SBM_PRESENTATION_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SBM_PRESENTATION_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'sbm_presentation_type')) AS sbm_presentation_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_sub_modulesbkp1303'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
