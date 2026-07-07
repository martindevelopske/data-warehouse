-- source: GIB.tq_gis.smtablespace_s  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'namedobject_id_sequenceid_') AS namedobject_id_sequenceid_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'namedobject_id_objecttype_') AS namedobject_id_objecttype_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tablespace_name_') AS tablespace_name_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tablespace_freespace_') AS tablespace_freespace_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tablespace_totalspace_') AS tablespace_totalspace_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tablespace_largestfext_') AS tablespace_largestfext_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'smtablespace_s'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
