-- source: GIB.tq_gis.object_privs  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'op_for_obj_id') AS op_for_obj_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'op_rol_id') AS op_rol_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'op_insert') AS op_insert,
  JSONExtractString(if(op = 'd', before_data, after_data), 'op_delete') AS op_delete,
  JSONExtractString(if(op = 'd', before_data, after_data), 'op_select') AS op_select,
  JSONExtractString(if(op = 'd', before_data, after_data), 'op_update') AS op_update,
  JSONExtractString(if(op = 'd', before_data, after_data), 'op_execute') AS op_execute,
  JSONExtractString(if(op = 'd', before_data, after_data), 'op_obj_type') AS op_obj_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'object_privs'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
