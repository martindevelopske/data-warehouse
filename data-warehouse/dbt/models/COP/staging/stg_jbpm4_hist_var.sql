-- source: COP.tq_crm.jbpm4_hist_var  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'DBID_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DBID_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbid_')) AS dbid_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DBVERSION_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DBVERSION_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbversion_')) AS dbversion_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PROCINSTID_'), JSONExtractString(if(op = 'd', before_data, after_data), 'PROCINSTID_'), JSONExtractString(if(op = 'd', before_data, after_data), 'procinstid_')) AS procinstid_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EXECUTIONID_'), JSONExtractString(if(op = 'd', before_data, after_data), 'EXECUTIONID_'), JSONExtractString(if(op = 'd', before_data, after_data), 'executionid_')) AS executionid_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'VARNAME_'), JSONExtractString(if(op = 'd', before_data, after_data), 'VARNAME_'), JSONExtractString(if(op = 'd', before_data, after_data), 'varname_')) AS varname_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'VALUE_'), JSONExtractString(if(op = 'd', before_data, after_data), 'VALUE_'), JSONExtractString(if(op = 'd', before_data, after_data), 'value_')) AS value_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'HPROCI_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'HPROCI_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'hproci_')) AS hproci_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'HTASK_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'HTASK_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'htask_')) AS htask_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'jbpm4_hist_var'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
