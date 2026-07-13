-- source: COP.tq_crm.tqc_dynamic_form_fieldsbkp1303  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'FFL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'FFL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ffl_code')) AS ffl_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FFL_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'FFL_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'ffl_id')) AS ffl_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FFL_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'FFL_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ffl_type')) AS ffl_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FFL_LABEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'FFL_LABEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'ffl_label')) AS ffl_label,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FFL_LABEL_JSON'), JSONExtractString(if(op = 'd', before_data, after_data), 'FFL_LABEL_JSON'), JSONExtractString(if(op = 'd', before_data, after_data), 'ffl_label_json')) AS ffl_label_json,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FFL_DYNAMIC_LABEL_JSON'), JSONExtractString(if(op = 'd', before_data, after_data), 'FFL_DYNAMIC_LABEL_JSON'), JSONExtractString(if(op = 'd', before_data, after_data), 'ffl_dynamic_label_json')) AS ffl_dynamic_label_json,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FFL_PLACEHOLDER_JSON'), JSONExtractString(if(op = 'd', before_data, after_data), 'FFL_PLACEHOLDER_JSON'), JSONExtractString(if(op = 'd', before_data, after_data), 'ffl_placeholder_json')) AS ffl_placeholder_json,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FFL_TOOLTIP_JSON'), JSONExtractString(if(op = 'd', before_data, after_data), 'FFL_TOOLTIP_JSON'), JSONExtractString(if(op = 'd', before_data, after_data), 'ffl_tooltip_json')) AS ffl_tooltip_json,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FFL_DEFAULT_VALUE'), JSONExtractString(if(op = 'd', before_data, after_data), 'FFL_DEFAULT_VALUE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ffl_default_value')) AS ffl_default_value,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FFL_IS_MANDATORY'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'FFL_IS_MANDATORY'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ffl_is_mandatory')) AS ffl_is_mandatory,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FFL_IS_VISIBLE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'FFL_IS_VISIBLE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ffl_is_visible')) AS ffl_is_visible,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FFL_IS_DISABLED'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'FFL_IS_DISABLED'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ffl_is_disabled')) AS ffl_is_disabled,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FFL_ORDER'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'FFL_ORDER'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ffl_order')) AS ffl_order,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FFL_VALIDATIONS_JSON'), JSONExtractString(if(op = 'd', before_data, after_data), 'FFL_VALIDATIONS_JSON'), JSONExtractString(if(op = 'd', before_data, after_data), 'ffl_validations_json')) AS ffl_validations_json,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FFL_CONDITIONS_JSON'), JSONExtractString(if(op = 'd', before_data, after_data), 'FFL_CONDITIONS_JSON'), JSONExtractString(if(op = 'd', before_data, after_data), 'ffl_conditions_json')) AS ffl_conditions_json,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FFL_OPTIONS_JSON'), JSONExtractString(if(op = 'd', before_data, after_data), 'FFL_OPTIONS_JSON'), JSONExtractString(if(op = 'd', before_data, after_data), 'ffl_options_json')) AS ffl_options_json,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FFL_FRM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'FFL_FRM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ffl_frm_code')) AS ffl_frm_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FFL_FRG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'FFL_FRG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ffl_frg_code')) AS ffl_frg_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FFL_FSB_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'FFL_FSB_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ffl_fsb_code')) AS ffl_fsb_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FFL_SCR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'FFL_SCR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ffl_scr_code')) AS ffl_scr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FFL_SBM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'FFL_SBM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ffl_sbm_code')) AS ffl_sbm_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FFL_IS_PROTECTED'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'FFL_IS_PROTECTED'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ffl_is_protected')) AS ffl_is_protected,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FFL_SHOW_TOOLTIP'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'FFL_SHOW_TOOLTIP'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ffl_show_tooltip')) AS ffl_show_tooltip,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_dynamic_form_fieldsbkp1303'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
