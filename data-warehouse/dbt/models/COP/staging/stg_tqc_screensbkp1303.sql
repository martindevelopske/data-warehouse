-- source: COP.tq_crm.tqc_screensbkp1303  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'SCR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SCR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'scr_code')) AS scr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SCR_SBM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SCR_SBM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'scr_sbm_code')) AS scr_sbm_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SCR_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'SCR_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'scr_id')) AS scr_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SCR_LABEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'SCR_LABEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'scr_label')) AS scr_label,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SCR_LABEL_JSON'), JSONExtractString(if(op = 'd', before_data, after_data), 'SCR_LABEL_JSON'), JSONExtractString(if(op = 'd', before_data, after_data), 'scr_label_json')) AS scr_label_json,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SCR_IS_VISIBLE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SCR_IS_VISIBLE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'scr_is_visible')) AS scr_is_visible,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SCR_ORDER'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SCR_ORDER'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'scr_order')) AS scr_order,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SCR_PRESENTATION_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SCR_PRESENTATION_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'scr_presentation_type')) AS scr_presentation_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SCR_TARGET_ENTITY_SHORT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'SCR_TARGET_ENTITY_SHORT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'scr_target_entity_short_desc')) AS scr_target_entity_short_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SCR_TITLE_JSON'), JSONExtractString(if(op = 'd', before_data, after_data), 'SCR_TITLE_JSON'), JSONExtractString(if(op = 'd', before_data, after_data), 'scr_title_json')) AS scr_title_json,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_screensbkp1303'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
