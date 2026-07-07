-- source: GIB.tq_gis.jbpm4_hist_procinst_gis  topic: GIB_tq_gis_high
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbid_')     AS dbid_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbversion_') AS dbversion_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'id_')      AS id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'procdefid_') AS procdefid_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'key_')     AS key_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'start_')   AS start_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'end_')     AS end_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'duration_') AS duration_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'state_')   AS state_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'endactivity_') AS endactivity_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'nextidx_')  AS nextidx_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_high
WHERE source_table = 'jbpm4_hist_procinst_gis'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
