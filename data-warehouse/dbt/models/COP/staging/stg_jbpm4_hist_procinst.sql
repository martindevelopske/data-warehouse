-- source: COP.tq_crm.jbpm4_hist_procinst  topic: COP_tq_crm_high
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'DBID_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DBID_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbid_')) AS dbid_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DBVERSION_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DBVERSION_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbversion_')) AS dbversion_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ID_'), JSONExtractString(if(op = 'd', before_data, after_data), 'ID_'), JSONExtractString(if(op = 'd', before_data, after_data), 'id_')) AS id_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PROCDEFID_'), JSONExtractString(if(op = 'd', before_data, after_data), 'PROCDEFID_'), JSONExtractString(if(op = 'd', before_data, after_data), 'procdefid_')) AS procdefid_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'KEY_'), JSONExtractString(if(op = 'd', before_data, after_data), 'KEY_'), JSONExtractString(if(op = 'd', before_data, after_data), 'key_')) AS key_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'START_'), JSONExtractString(if(op = 'd', before_data, after_data), 'START_'), JSONExtractString(if(op = 'd', before_data, after_data), 'start_')) AS start_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'END_'), JSONExtractString(if(op = 'd', before_data, after_data), 'END_'), JSONExtractString(if(op = 'd', before_data, after_data), 'end_')) AS end_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DURATION_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DURATION_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'duration_')) AS duration_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STATE_'), JSONExtractString(if(op = 'd', before_data, after_data), 'STATE_'), JSONExtractString(if(op = 'd', before_data, after_data), 'state_')) AS state_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ENDACTIVITY_'), JSONExtractString(if(op = 'd', before_data, after_data), 'ENDACTIVITY_'), JSONExtractString(if(op = 'd', before_data, after_data), 'endactivity_')) AS endactivity_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'NEXTIDX_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'NEXTIDX_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'nextidx_')) AS nextidx_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_high
WHERE lower(source_table) = 'jbpm4_hist_procinst'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
