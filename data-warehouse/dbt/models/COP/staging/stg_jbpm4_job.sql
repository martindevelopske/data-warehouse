-- source: COP.tq_crm.jbpm4_job  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'DBID_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DBID_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbid_')) AS dbid_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLASS_'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLASS_'), JSONExtractString(if(op = 'd', before_data, after_data), 'class_')) AS class_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DBVERSION_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DBVERSION_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbversion_')) AS dbversion_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DUEDATE_'), JSONExtractString(if(op = 'd', before_data, after_data), 'DUEDATE_'), JSONExtractString(if(op = 'd', before_data, after_data), 'duedate_')) AS duedate_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STATE_'), JSONExtractString(if(op = 'd', before_data, after_data), 'STATE_'), JSONExtractString(if(op = 'd', before_data, after_data), 'state_')) AS state_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ISEXCLUSIVE_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ISEXCLUSIVE_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'isexclusive_')) AS isexclusive_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LOCKOWNER_'), JSONExtractString(if(op = 'd', before_data, after_data), 'LOCKOWNER_'), JSONExtractString(if(op = 'd', before_data, after_data), 'lockowner_')) AS lockowner_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LOCKEXPTIME_'), JSONExtractString(if(op = 'd', before_data, after_data), 'LOCKEXPTIME_'), JSONExtractString(if(op = 'd', before_data, after_data), 'lockexptime_')) AS lockexptime_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EXCEPTION_'), JSONExtractString(if(op = 'd', before_data, after_data), 'EXCEPTION_'), JSONExtractString(if(op = 'd', before_data, after_data), 'exception_')) AS exception_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RETRIES_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RETRIES_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'retries_')) AS retries_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PROCESSINSTANCE_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'PROCESSINSTANCE_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'processinstance_')) AS processinstance_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EXECUTION_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'EXECUTION_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'execution_')) AS execution_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CFG_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CFG_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cfg_')) AS cfg_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SIGNAL_'), JSONExtractString(if(op = 'd', before_data, after_data), 'SIGNAL_'), JSONExtractString(if(op = 'd', before_data, after_data), 'signal_')) AS signal_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EVENT_'), JSONExtractString(if(op = 'd', before_data, after_data), 'EVENT_'), JSONExtractString(if(op = 'd', before_data, after_data), 'event_')) AS event_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'REPEAT_'), JSONExtractString(if(op = 'd', before_data, after_data), 'REPEAT_'), JSONExtractString(if(op = 'd', before_data, after_data), 'repeat_')) AS repeat_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'jbpm4_job'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
