-- source: COP.tq_crm.tqc_form_sub_groupingsbkp1303  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'FSB_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'FSB_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'fsb_code')) AS fsb_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FSB_FRG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'FSB_FRG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'fsb_frg_code')) AS fsb_frg_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FSB_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'FSB_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'fsb_id')) AS fsb_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FSB_LABEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'FSB_LABEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'fsb_label')) AS fsb_label,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FSB_LABEL_JSON'), JSONExtractString(if(op = 'd', before_data, after_data), 'FSB_LABEL_JSON'), JSONExtractString(if(op = 'd', before_data, after_data), 'fsb_label_json')) AS fsb_label_json,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FSB_ADD_BTN_LABEL_JSON'), JSONExtractString(if(op = 'd', before_data, after_data), 'FSB_ADD_BTN_LABEL_JSON'), JSONExtractString(if(op = 'd', before_data, after_data), 'fsb_add_btn_label_json')) AS fsb_add_btn_label_json,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FSB_ORDER'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'FSB_ORDER'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'fsb_order')) AS fsb_order,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FSB_IS_VISIBLE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'FSB_IS_VISIBLE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'fsb_is_visible')) AS fsb_is_visible,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FSB_PRESENTATION_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'FSB_PRESENTATION_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'fsb_presentation_type')) AS fsb_presentation_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_form_sub_groupingsbkp1303'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
