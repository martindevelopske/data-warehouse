-- source: GIB.tq_gis.smparalleloperation_s  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'namedobject_id_sequenceid_') AS namedobject_id_sequenceid_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'namedobject_id_objecttype_') AS namedobject_id_objecttype_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'paralleloperation_name_') AS paralleloperation_name_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'paralleloperation_description_') AS paralleloperation_description_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'paralleloperation_parallel_') AS paralleloperation_parallel_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'builtinoperation_builtinid_') AS builtinoperation_builtinid_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'smparalleloperation_s'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
