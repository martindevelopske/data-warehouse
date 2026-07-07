-- source: GIB.tq_gis.jbpm4_variable_gis  topic: GIB_tq_gis_high
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbid_')     AS dbid_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'class_')   AS class_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbversion_') AS dbversion_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'key_')     AS key_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'converter_') AS converter_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hist_')     AS hist_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'execution_') AS execution_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'task_')     AS task_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'lob_')      AS lob_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'date_value_') AS date_value_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'double_value_') AS double_value_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'classname_') AS classname_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'long_value_') AS long_value_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'string_value_') AS string_value_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'text_value_') AS text_value_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'exesys_')   AS exesys_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_high
WHERE source_table = 'jbpm4_variable_gis'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
