-- source: GIB.tq_gis.smdatabase_s  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'namedobject_id_sequenceid_') AS namedobject_id_sequenceid_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'namedobject_id_objecttype_') AS namedobject_id_objecttype_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'database_name_') AS database_name_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'database_description_') AS database_description_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'database_connectstring_') AS database_connectstring_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'database_state_') AS database_state_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'database_archivelm_') AS database_archivelm_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'smdatabase_s'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
