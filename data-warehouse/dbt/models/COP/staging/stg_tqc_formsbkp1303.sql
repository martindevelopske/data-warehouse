-- source: COP.tq_crm.tqc_formsbkp1303  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'FRM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'FRM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'frm_code')) AS frm_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FRM_SCR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'FRM_SCR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'frm_scr_code')) AS frm_scr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FRM_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'FRM_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'frm_id')) AS frm_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FRM_LABEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'FRM_LABEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'frm_label')) AS frm_label,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FRM_LABEL_JSON'), JSONExtractString(if(op = 'd', before_data, after_data), 'FRM_LABEL_JSON'), JSONExtractString(if(op = 'd', before_data, after_data), 'frm_label_json')) AS frm_label_json,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FRM_IS_VISIBLE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'FRM_IS_VISIBLE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'frm_is_visible')) AS frm_is_visible,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FRM_ORDER'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'FRM_ORDER'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'frm_order')) AS frm_order,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FRM_PRESENTATION_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'FRM_PRESENTATION_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'frm_presentation_type')) AS frm_presentation_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_formsbkp1303'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
