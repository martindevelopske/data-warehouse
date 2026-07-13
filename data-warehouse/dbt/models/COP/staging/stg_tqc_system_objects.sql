-- source: COP.tq_crm.tqc_system_objects  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'OBJ_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'OBJ_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'obj_code')) AS obj_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OBJ_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'OBJ_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'obj_sys_code')) AS obj_sys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OBJ_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'OBJ_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'obj_name')) AS obj_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OBJ_OT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'OBJ_OT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'obj_ot_code')) AS obj_ot_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OBJ_HELP'), JSONExtractString(if(op = 'd', before_data, after_data), 'OBJ_HELP'), JSONExtractString(if(op = 'd', before_data, after_data), 'obj_help')) AS obj_help,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OBJ_LABEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'OBJ_LABEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'obj_label')) AS obj_label,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OBJ_FILE_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'OBJ_FILE_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'obj_file_name')) AS obj_file_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_system_objects'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
