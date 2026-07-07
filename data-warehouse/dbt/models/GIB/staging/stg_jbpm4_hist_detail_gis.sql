-- source: GIB.tq_gis.jbpm4_hist_detail_gis  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbid_')     AS dbid_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'class_')   AS class_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbversion_') AS dbversion_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'userid_')  AS userid_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'time_')    AS time_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hproci_')   AS hproci_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hprociidx_') AS hprociidx_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hacti_')    AS hacti_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hactiidx_') AS hactiidx_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'htask_')    AS htask_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'htaskidx_') AS htaskidx_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hvar_')     AS hvar_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hvaridx_')  AS hvaridx_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'message_') AS message_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'old_int_')  AS old_int_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'new_int_')  AS new_int_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'old_str_') AS old_str_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'new_str_') AS new_str_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'old_time_') AS old_time_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'new_time_') AS new_time_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'parent_')   AS parent_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'parent_idx_') AS parent_idx_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'jbpm4_hist_detail_gis'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
