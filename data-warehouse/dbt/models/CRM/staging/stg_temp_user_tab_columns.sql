-- source: CRM.tq_crm.temp_user_tab_columns  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'table_name') AS table_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'column_name') AS column_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'data_type') AS data_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'data_type_mod') AS data_type_mod,
  JSONExtractString(if(op = 'd', before_data, after_data), 'data_type_owner') AS data_type_owner,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'data_length') AS data_length,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'data_precision') AS data_precision,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'data_scale') AS data_scale,
  JSONExtractString(if(op = 'd', before_data, after_data), 'nullable') AS nullable,
  JSONExtractString(if(op = 'd', before_data, after_data), 'column_id') AS column_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'default_length') AS default_length,
  JSONExtractString(if(op = 'd', before_data, after_data), 'data_default') AS data_default,
  JSONExtractString(if(op = 'd', before_data, after_data), 'num_distinct') AS num_distinct,
  JSONExtractString(if(op = 'd', before_data, after_data), 'low_value') AS low_value,
  JSONExtractString(if(op = 'd', before_data, after_data), 'high_value') AS high_value,
  JSONExtractString(if(op = 'd', before_data, after_data), 'density')  AS density,
  JSONExtractString(if(op = 'd', before_data, after_data), 'num_nulls') AS num_nulls,
  JSONExtractString(if(op = 'd', before_data, after_data), 'num_buckets') AS num_buckets,
  JSONExtractString(if(op = 'd', before_data, after_data), 'last_analyzed') AS last_analyzed,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sample_size') AS sample_size,
  JSONExtractString(if(op = 'd', before_data, after_data), 'character_set_name') AS character_set_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'char_col_decl_length') AS char_col_decl_length,
  JSONExtractString(if(op = 'd', before_data, after_data), 'global_stats') AS global_stats,
  JSONExtractString(if(op = 'd', before_data, after_data), 'user_stats') AS user_stats,
  JSONExtractString(if(op = 'd', before_data, after_data), 'avg_col_len') AS avg_col_len,
  JSONExtractString(if(op = 'd', before_data, after_data), 'char_length') AS char_length,
  JSONExtractString(if(op = 'd', before_data, after_data), 'char_used') AS char_used,
  JSONExtractString(if(op = 'd', before_data, after_data), 'v80_fmt_image') AS v80_fmt_image,
  JSONExtractString(if(op = 'd', before_data, after_data), 'data_upgraded') AS data_upgraded,
  JSONExtractString(if(op = 'd', before_data, after_data), 'histogram') AS histogram,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'temp_user_tab_columns'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
