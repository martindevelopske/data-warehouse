-- source: COP.tq_crm.hte_screen_fields  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')) AS rn_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SF_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SF_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sf_id')) AS sf_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SF_MAX'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SF_MAX'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sf_max')) AS sf_max,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SF_MIN'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SF_MIN'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sf_min')) AS sf_min,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SF_SCREEN_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SF_SCREEN_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sf_screen_id')) AS sf_screen_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SF_ORDER'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SF_ORDER'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sf_order')) AS sf_order,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SF_APPLICABLE_LEVEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'SF_APPLICABLE_LEVEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'sf_applicable_level')) AS sf_applicable_level,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SF_DATA_SOURCE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SF_DATA_SOURCE'), JSONExtractString(if(op = 'd', before_data, after_data), 'sf_data_source')) AS sf_data_source,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SF_DATA_SOURCE_FIELD'), JSONExtractString(if(op = 'd', before_data, after_data), 'SF_DATA_SOURCE_FIELD'), JSONExtractString(if(op = 'd', before_data, after_data), 'sf_data_source_field')) AS sf_data_source_field,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SF_DATA_SOURCE_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SF_DATA_SOURCE_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'sf_data_source_type')) AS sf_data_source_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SF_DEFAULT_VALUE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SF_DEFAULT_VALUE'), JSONExtractString(if(op = 'd', before_data, after_data), 'sf_default_value')) AS sf_default_value,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SF_DEPENDS_ON'), JSONExtractString(if(op = 'd', before_data, after_data), 'SF_DEPENDS_ON'), JSONExtractString(if(op = 'd', before_data, after_data), 'sf_depends_on')) AS sf_depends_on,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SF_ENABLED'), JSONExtractString(if(op = 'd', before_data, after_data), 'SF_ENABLED'), JSONExtractString(if(op = 'd', before_data, after_data), 'sf_enabled')) AS sf_enabled,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SF_HIDDEN'), JSONExtractString(if(op = 'd', before_data, after_data), 'SF_HIDDEN'), JSONExtractString(if(op = 'd', before_data, after_data), 'sf_hidden')) AS sf_hidden,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SF_IS_MANDATORY'), JSONExtractString(if(op = 'd', before_data, after_data), 'SF_IS_MANDATORY'), JSONExtractString(if(op = 'd', before_data, after_data), 'sf_is_mandatory')) AS sf_is_mandatory,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SF_LABEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'SF_LABEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'sf_label')) AS sf_label,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SF_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'SF_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'sf_name')) AS sf_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SF_OPTIONS_URL'), JSONExtractString(if(op = 'd', before_data, after_data), 'SF_OPTIONS_URL'), JSONExtractString(if(op = 'd', before_data, after_data), 'sf_options_url')) AS sf_options_url,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SF_PLACEHOLDER'), JSONExtractString(if(op = 'd', before_data, after_data), 'SF_PLACEHOLDER'), JSONExtractString(if(op = 'd', before_data, after_data), 'sf_placeholder')) AS sf_placeholder,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SF_PRIORITY'), JSONExtractString(if(op = 'd', before_data, after_data), 'SF_PRIORITY'), JSONExtractString(if(op = 'd', before_data, after_data), 'sf_priority')) AS sf_priority,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SF_READ_ONLY'), JSONExtractString(if(op = 'd', before_data, after_data), 'SF_READ_ONLY'), JSONExtractString(if(op = 'd', before_data, after_data), 'sf_read_only')) AS sf_read_only,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SF_REGEX_VALUE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SF_REGEX_VALUE'), JSONExtractString(if(op = 'd', before_data, after_data), 'sf_regex_value')) AS sf_regex_value,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SF_SCHEDULE_LEVEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'SF_SCHEDULE_LEVEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'sf_schedule_level')) AS sf_schedule_level,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SF_TOOL_TIP'), JSONExtractString(if(op = 'd', before_data, after_data), 'SF_TOOL_TIP'), JSONExtractString(if(op = 'd', before_data, after_data), 'sf_tool_tip')) AS sf_tool_tip,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SF_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SF_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'sf_type')) AS sf_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SF_VALIDATION_RULES'), JSONExtractString(if(op = 'd', before_data, after_data), 'SF_VALIDATION_RULES'), JSONExtractString(if(op = 'd', before_data, after_data), 'sf_validation_rules')) AS sf_validation_rules,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'hte_screen_fields'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
