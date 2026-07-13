-- source: COP.tq_crm.tqc_form_fields  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'FM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'FM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'fm_code')) AS fm_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FM_MODULE'), JSONExtractString(if(op = 'd', before_data, after_data), 'FM_MODULE'), JSONExtractString(if(op = 'd', before_data, after_data), 'fm_module')) AS fm_module,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FM_FIELD_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'FM_FIELD_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'fm_field_name')) AS fm_field_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FM_MANDATORY'), JSONExtractString(if(op = 'd', before_data, after_data), 'FM_MANDATORY'), JSONExtractString(if(op = 'd', before_data, after_data), 'fm_mandatory')) AS fm_mandatory,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FM_FIELD_LABEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'FM_FIELD_LABEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'fm_field_label')) AS fm_field_label,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FM_VISIBLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'FM_VISIBLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'fm_visible')) AS fm_visible,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FM_SCREEN_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'FM_SCREEN_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'fm_screen_name')) AS fm_screen_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FM_DISABLED'), JSONExtractString(if(op = 'd', before_data, after_data), 'FM_DISABLED'), JSONExtractString(if(op = 'd', before_data, after_data), 'fm_disabled')) AS fm_disabled,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FM_LMS_MANDATORY'), JSONExtractString(if(op = 'd', before_data, after_data), 'FM_LMS_MANDATORY'), JSONExtractString(if(op = 'd', before_data, after_data), 'fm_lms_mandatory')) AS fm_lms_mandatory,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FM_GIS_MANDATORY'), JSONExtractString(if(op = 'd', before_data, after_data), 'FM_GIS_MANDATORY'), JSONExtractString(if(op = 'd', before_data, after_data), 'fm_gis_mandatory')) AS fm_gis_mandatory,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FM_UI_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'FM_UI_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'fm_ui_id')) AS fm_ui_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FM_SESSION_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'FM_SESSION_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'fm_session_id')) AS fm_session_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FM_VALIDATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'FM_VALIDATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'fm_validate')) AS fm_validate,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FM_GROUP_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'FM_GROUP_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'fm_group_id')) AS fm_group_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FM_GROUP_ORDERING'), JSONExtractString(if(op = 'd', before_data, after_data), 'FM_GROUP_ORDERING'), JSONExtractString(if(op = 'd', before_data, after_data), 'fm_group_ordering')) AS fm_group_ordering,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_form_fields'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
