-- source: CRM.tq_crm.tqc_dynamic_form_fieldsbkp1303  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ffl_code')  AS ffl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ffl_id')   AS ffl_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ffl_type') AS ffl_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ffl_label') AS ffl_label,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ffl_label_json') AS ffl_label_json,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ffl_dynamic_label_json') AS ffl_dynamic_label_json,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ffl_placeholder_json') AS ffl_placeholder_json,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ffl_tooltip_json') AS ffl_tooltip_json,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ffl_default_value') AS ffl_default_value,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ffl_is_mandatory') AS ffl_is_mandatory,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ffl_is_visible') AS ffl_is_visible,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ffl_is_disabled') AS ffl_is_disabled,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ffl_order') AS ffl_order,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ffl_validations_json') AS ffl_validations_json,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ffl_conditions_json') AS ffl_conditions_json,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ffl_options_json') AS ffl_options_json,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ffl_frm_code') AS ffl_frm_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ffl_frg_code') AS ffl_frg_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ffl_fsb_code') AS ffl_fsb_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ffl_scr_code') AS ffl_scr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ffl_sbm_code') AS ffl_sbm_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ffl_is_protected') AS ffl_is_protected,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ffl_show_tooltip') AS ffl_show_tooltip,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_dynamic_form_fieldsbkp1303'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
