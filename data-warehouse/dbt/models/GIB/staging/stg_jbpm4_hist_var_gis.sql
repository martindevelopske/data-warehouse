-- source: GIB.tq_gis.jbpm4_hist_var_gis  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbid_')     AS dbid_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbversion_') AS dbversion_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'procinstid_') AS procinstid_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'executionid_') AS executionid_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'varname_') AS varname_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'value_')   AS value_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hproci_')   AS hproci_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'htask_')    AS htask_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'jbpm4_hist_var_gis'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
