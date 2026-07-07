-- source: CRM.tq_crm.hte_screen_fields  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sf_id')     AS sf_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sf_max')    AS sf_max,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sf_min')    AS sf_min,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sf_screen_id') AS sf_screen_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sf_order')  AS sf_order,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sf_applicable_level') AS sf_applicable_level,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sf_data_source') AS sf_data_source,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sf_data_source_field') AS sf_data_source_field,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sf_data_source_type') AS sf_data_source_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sf_default_value') AS sf_default_value,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sf_depends_on') AS sf_depends_on,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sf_enabled') AS sf_enabled,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sf_hidden') AS sf_hidden,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sf_is_mandatory') AS sf_is_mandatory,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sf_label') AS sf_label,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sf_name')  AS sf_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sf_options_url') AS sf_options_url,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sf_placeholder') AS sf_placeholder,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sf_priority') AS sf_priority,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sf_read_only') AS sf_read_only,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sf_regex_value') AS sf_regex_value,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sf_schedule_level') AS sf_schedule_level,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sf_tool_tip') AS sf_tool_tip,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sf_type')  AS sf_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sf_validation_rules') AS sf_validation_rules,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'hte_screen_fields'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
