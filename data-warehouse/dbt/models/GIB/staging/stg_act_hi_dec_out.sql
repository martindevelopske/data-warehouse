-- source: GIB.tq_gis.act_hi_dec_out  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'id_')      AS id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dec_inst_id_') AS dec_inst_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clause_id_') AS clause_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clause_name_') AS clause_name_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rule_id_') AS rule_id_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rule_order_') AS rule_order_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'var_name_') AS var_name_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'var_type_') AS var_type_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bytearray_id_') AS bytearray_id_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'double_')   AS double_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'long_')     AS long_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'text_')    AS text_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'text2_')   AS text2_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tenant_id_') AS tenant_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'create_time_') AS create_time_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'root_proc_inst_id_') AS root_proc_inst_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'removal_time_') AS removal_time_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'act_hi_dec_out'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
