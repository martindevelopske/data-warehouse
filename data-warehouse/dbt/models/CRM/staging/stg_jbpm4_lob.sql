-- source: CRM.tq_crm.jbpm4_lob  topic: CRM_tq_crm_low
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbid_')     AS dbid_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbversion_') AS dbversion_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'blob_value_') AS blob_value_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'deployment_') AS deployment_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'name_')    AS name_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_low
WHERE source_table = 'jbpm4_lob'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
