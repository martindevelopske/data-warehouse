-- source: CRM.tq_crm.temp_form_fields  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fm_code')   AS fm_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fm_module') AS fm_module,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fm_field_name') AS fm_field_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fm_mandatory') AS fm_mandatory,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fm_field_label') AS fm_field_label,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fm_visible') AS fm_visible,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fm_screen_name') AS fm_screen_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fm_disabled') AS fm_disabled,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fm_lms_mandatory') AS fm_lms_mandatory,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fm_gis_mandatory') AS fm_gis_mandatory,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fm_group_id') AS fm_group_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fm_ui_id') AS fm_ui_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fm_session_id') AS fm_session_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fm_group_ordering') AS fm_group_ordering,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fm_validate') AS fm_validate,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'temp_form_fields'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
