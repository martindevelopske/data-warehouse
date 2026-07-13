-- source: COP.tq_crm.tqc_system_object_privs  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'SOP_OBJ_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SOP_OBJ_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sop_obj_code')) AS sop_obj_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SOP_SRL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SOP_SRL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sop_srl_code')) AS sop_srl_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SOP_INSERT'), JSONExtractString(if(op = 'd', before_data, after_data), 'SOP_INSERT'), JSONExtractString(if(op = 'd', before_data, after_data), 'sop_insert')) AS sop_insert,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SOP_DELETE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SOP_DELETE'), JSONExtractString(if(op = 'd', before_data, after_data), 'sop_delete')) AS sop_delete,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SOP_SELECT'), JSONExtractString(if(op = 'd', before_data, after_data), 'SOP_SELECT'), JSONExtractString(if(op = 'd', before_data, after_data), 'sop_select')) AS sop_select,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SOP_UPDATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SOP_UPDATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'sop_update')) AS sop_update,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SOP_EXECUTE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SOP_EXECUTE'), JSONExtractString(if(op = 'd', before_data, after_data), 'sop_execute')) AS sop_execute,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_system_object_privs'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
