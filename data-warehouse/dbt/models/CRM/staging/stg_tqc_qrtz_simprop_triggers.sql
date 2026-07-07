-- source: CRM.tq_crm.tqc_qrtz_simprop_triggers  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'sched_name') AS sched_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trigger_name') AS trigger_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trigger_group') AS trigger_group,
  JSONExtractString(if(op = 'd', before_data, after_data), 'str_prop_1') AS str_prop_1,
  JSONExtractString(if(op = 'd', before_data, after_data), 'str_prop_2') AS str_prop_2,
  JSONExtractString(if(op = 'd', before_data, after_data), 'str_prop_3') AS str_prop_3,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'int_prop_1') AS int_prop_1,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'int_prop_2') AS int_prop_2,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'long_prop_1') AS long_prop_1,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'long_prop_2') AS long_prop_2,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dec_prop_1') AS dec_prop_1,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dec_prop_2') AS dec_prop_2,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bool_prop_1') AS bool_prop_1,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bool_prop_2') AS bool_prop_2,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_qrtz_simprop_triggers'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
