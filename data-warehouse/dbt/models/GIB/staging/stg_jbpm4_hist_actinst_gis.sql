-- source: GIB.tq_gis.jbpm4_hist_actinst_gis  topic: GIB_tq_gis_low
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbid_')     AS dbid_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'class_')   AS class_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbversion_') AS dbversion_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hproci_')   AS hproci_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'type_')    AS type_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'execution_') AS execution_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'activity_name_') AS activity_name_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'start_')   AS start_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'end_')     AS end_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'duration_') AS duration_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'transition_') AS transition_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'nextidx_')  AS nextidx_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'htask_')    AS htask_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_low
WHERE source_table = 'jbpm4_hist_actinst_gis'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
