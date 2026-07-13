-- source: COP.tq_crm.tqc_form_groupingsbkp1303  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'FRG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'FRG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'frg_code')) AS frg_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FRG_FRM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'FRG_FRM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'frg_frm_code')) AS frg_frm_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FRG_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'FRG_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'frg_id')) AS frg_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FRG_LABEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'FRG_LABEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'frg_label')) AS frg_label,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FRG_LABEL_JSON'), JSONExtractString(if(op = 'd', before_data, after_data), 'FRG_LABEL_JSON'), JSONExtractString(if(op = 'd', before_data, after_data), 'frg_label_json')) AS frg_label_json,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FRG_ORDER'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'FRG_ORDER'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'frg_order')) AS frg_order,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FRG_SCR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'FRG_SCR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'frg_scr_code')) AS frg_scr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FRG_IS_VISIBLE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'FRG_IS_VISIBLE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'frg_is_visible')) AS frg_is_visible,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FRG_SBM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'FRG_SBM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'frg_sbm_code')) AS frg_sbm_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FRG_PRESENTATION_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'FRG_PRESENTATION_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'frg_presentation_type')) AS frg_presentation_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_form_groupingsbkp1303'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
