-- source: COP.tq_crm.jbpm4_variable  topic: COP_tq_crm_high
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'DBID_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DBID_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbid_')) AS dbid_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLASS_'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLASS_'), JSONExtractString(if(op = 'd', before_data, after_data), 'class_')) AS class_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DBVERSION_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DBVERSION_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbversion_')) AS dbversion_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'KEY_'), JSONExtractString(if(op = 'd', before_data, after_data), 'KEY_'), JSONExtractString(if(op = 'd', before_data, after_data), 'key_')) AS key_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CONVERTER_'), JSONExtractString(if(op = 'd', before_data, after_data), 'CONVERTER_'), JSONExtractString(if(op = 'd', before_data, after_data), 'converter_')) AS converter_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'HIST_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'HIST_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'hist_')) AS hist_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EXECUTION_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'EXECUTION_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'execution_')) AS execution_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TASK_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TASK_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'task_')) AS task_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LOB_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'LOB_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'lob_')) AS lob_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DATE_VALUE_'), JSONExtractString(if(op = 'd', before_data, after_data), 'DATE_VALUE_'), JSONExtractString(if(op = 'd', before_data, after_data), 'date_value_')) AS date_value_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DOUBLE_VALUE_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DOUBLE_VALUE_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'double_value_')) AS double_value_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLASSNAME_'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLASSNAME_'), JSONExtractString(if(op = 'd', before_data, after_data), 'classname_')) AS classname_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LONG_VALUE_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'LONG_VALUE_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'long_value_')) AS long_value_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STRING_VALUE_'), JSONExtractString(if(op = 'd', before_data, after_data), 'STRING_VALUE_'), JSONExtractString(if(op = 'd', before_data, after_data), 'string_value_')) AS string_value_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TEXT_VALUE_'), JSONExtractString(if(op = 'd', before_data, after_data), 'TEXT_VALUE_'), JSONExtractString(if(op = 'd', before_data, after_data), 'text_value_')) AS text_value_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EXESYS_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'EXESYS_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'exesys_')) AS exesys_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_high
WHERE lower(source_table) = 'jbpm4_variable'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
