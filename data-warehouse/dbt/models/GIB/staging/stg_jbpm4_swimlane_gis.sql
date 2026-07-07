-- source: GIB.tq_gis.jbpm4_swimlane_gis  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbid_')     AS dbid_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbversion_') AS dbversion_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'name_')    AS name_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'assignee_') AS assignee_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'execution_') AS execution_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'jbpm4_swimlane_gis'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
