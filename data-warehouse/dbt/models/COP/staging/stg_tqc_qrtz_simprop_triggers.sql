-- source: COP.tq_crm.tqc_qrtz_simprop_triggers  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'SCHED_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'SCHED_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'sched_name')) AS sched_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TRIGGER_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'TRIGGER_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'trigger_name')) AS trigger_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TRIGGER_GROUP'), JSONExtractString(if(op = 'd', before_data, after_data), 'TRIGGER_GROUP'), JSONExtractString(if(op = 'd', before_data, after_data), 'trigger_group')) AS trigger_group,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STR_PROP_1'), JSONExtractString(if(op = 'd', before_data, after_data), 'STR_PROP_1'), JSONExtractString(if(op = 'd', before_data, after_data), 'str_prop_1')) AS str_prop_1,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STR_PROP_2'), JSONExtractString(if(op = 'd', before_data, after_data), 'STR_PROP_2'), JSONExtractString(if(op = 'd', before_data, after_data), 'str_prop_2')) AS str_prop_2,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STR_PROP_3'), JSONExtractString(if(op = 'd', before_data, after_data), 'STR_PROP_3'), JSONExtractString(if(op = 'd', before_data, after_data), 'str_prop_3')) AS str_prop_3,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INT_PROP_1'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'INT_PROP_1'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'int_prop_1')) AS int_prop_1,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INT_PROP_2'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'INT_PROP_2'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'int_prop_2')) AS int_prop_2,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LONG_PROP_1'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'LONG_PROP_1'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'long_prop_1')) AS long_prop_1,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LONG_PROP_2'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'LONG_PROP_2'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'long_prop_2')) AS long_prop_2,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DEC_PROP_1'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DEC_PROP_1'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'dec_prop_1')) AS dec_prop_1,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DEC_PROP_2'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DEC_PROP_2'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'dec_prop_2')) AS dec_prop_2,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BOOL_PROP_1'), JSONExtractString(if(op = 'd', before_data, after_data), 'BOOL_PROP_1'), JSONExtractString(if(op = 'd', before_data, after_data), 'bool_prop_1')) AS bool_prop_1,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BOOL_PROP_2'), JSONExtractString(if(op = 'd', before_data, after_data), 'BOOL_PROP_2'), JSONExtractString(if(op = 'd', before_data, after_data), 'bool_prop_2')) AS bool_prop_2,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_qrtz_simprop_triggers'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
