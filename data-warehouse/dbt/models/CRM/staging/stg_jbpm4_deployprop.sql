-- source: CRM.tq_crm.jbpm4_deployprop  topic: CRM_tq_crm_low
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
FROM raw.CRM_tq_crm_low
WHERE source_table = 'jbpm4_deployprop'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
