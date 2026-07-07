-- source: GIB.tq_gis.jbpm4_deployprop_gis  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbid_')     AS dbid_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'deployment_') AS deployment_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'objname_') AS objname_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'key_')     AS key_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'stringval_') AS stringval_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'longval_')  AS longval_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'jbpm4_deployprop_gis'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
