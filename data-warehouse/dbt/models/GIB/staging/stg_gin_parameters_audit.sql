-- source: GIB.tq_gis.gin_parameters_audit  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'new_param_name') AS new_param_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'new_param_value') AS new_param_value,
  JSONExtractString(if(op = 'd', before_data, after_data), 'new_param_status') AS new_param_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'old_param_name') AS old_param_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'old_param_value') AS old_param_value,
  JSONExtractString(if(op = 'd', before_data, after_data), 'old_param_status') AS old_param_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'changed_by') AS changed_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'change_dt') AS change_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'changed_machine') AS changed_machine,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_parameters_audit'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
