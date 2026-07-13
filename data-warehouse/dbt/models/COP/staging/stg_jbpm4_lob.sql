-- source: COP.tq_crm.jbpm4_lob  topic: COP_tq_crm_low
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'DBID_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DBID_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbid_')) AS dbid_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DBVERSION_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DBVERSION_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbversion_')) AS dbversion_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BLOB_VALUE_'), JSONExtractString(if(op = 'd', before_data, after_data), 'BLOB_VALUE_'), JSONExtractString(if(op = 'd', before_data, after_data), 'blob_value_')) AS blob_value_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DEPLOYMENT_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DEPLOYMENT_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'deployment_')) AS deployment_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'NAME_'), JSONExtractString(if(op = 'd', before_data, after_data), 'NAME_'), JSONExtractString(if(op = 'd', before_data, after_data), 'name_')) AS name_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_low
WHERE lower(source_table) = 'jbpm4_lob'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
