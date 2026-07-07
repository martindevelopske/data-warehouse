-- source: GIB.tq_gis.smpackage_s  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'namedobject_id_sequenceid_') AS namedobject_id_sequenceid_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'namedobject_id_objecttype_') AS namedobject_id_objecttype_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'package_name_') AS package_name_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'package_os_') AS package_os_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'package_creationdate_') AS package_creationdate_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'package_state_') AS package_state_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'smpackage_s'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
