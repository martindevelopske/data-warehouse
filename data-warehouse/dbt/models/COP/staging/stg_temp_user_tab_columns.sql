-- source: COP.tq_crm.temp_user_tab_columns  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'TABLE_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'TABLE_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'table_name')) AS table_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'COLUMN_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'COLUMN_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'column_name')) AS column_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DATA_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'DATA_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'data_type')) AS data_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DATA_TYPE_MOD'), JSONExtractString(if(op = 'd', before_data, after_data), 'DATA_TYPE_MOD'), JSONExtractString(if(op = 'd', before_data, after_data), 'data_type_mod')) AS data_type_mod,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DATA_TYPE_OWNER'), JSONExtractString(if(op = 'd', before_data, after_data), 'DATA_TYPE_OWNER'), JSONExtractString(if(op = 'd', before_data, after_data), 'data_type_owner')) AS data_type_owner,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DATA_LENGTH'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DATA_LENGTH'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'data_length')) AS data_length,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DATA_PRECISION'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DATA_PRECISION'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'data_precision')) AS data_precision,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DATA_SCALE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DATA_SCALE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'data_scale')) AS data_scale,
  if(JSONHas(if(op = 'd', before_data, after_data), 'NULLABLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'NULLABLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'nullable')) AS nullable,
  if(JSONHas(if(op = 'd', before_data, after_data), 'COLUMN_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'COLUMN_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'column_id')) AS column_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DEFAULT_LENGTH'), JSONExtractString(if(op = 'd', before_data, after_data), 'DEFAULT_LENGTH'), JSONExtractString(if(op = 'd', before_data, after_data), 'default_length')) AS default_length,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DATA_DEFAULT'), JSONExtractString(if(op = 'd', before_data, after_data), 'DATA_DEFAULT'), JSONExtractString(if(op = 'd', before_data, after_data), 'data_default')) AS data_default,
  if(JSONHas(if(op = 'd', before_data, after_data), 'NUM_DISTINCT'), JSONExtractString(if(op = 'd', before_data, after_data), 'NUM_DISTINCT'), JSONExtractString(if(op = 'd', before_data, after_data), 'num_distinct')) AS num_distinct,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LOW_VALUE'), JSONExtractString(if(op = 'd', before_data, after_data), 'LOW_VALUE'), JSONExtractString(if(op = 'd', before_data, after_data), 'low_value')) AS low_value,
  if(JSONHas(if(op = 'd', before_data, after_data), 'HIGH_VALUE'), JSONExtractString(if(op = 'd', before_data, after_data), 'HIGH_VALUE'), JSONExtractString(if(op = 'd', before_data, after_data), 'high_value')) AS high_value,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DENSITY'), JSONExtractString(if(op = 'd', before_data, after_data), 'DENSITY'), JSONExtractString(if(op = 'd', before_data, after_data), 'density')) AS density,
  if(JSONHas(if(op = 'd', before_data, after_data), 'NUM_NULLS'), JSONExtractString(if(op = 'd', before_data, after_data), 'NUM_NULLS'), JSONExtractString(if(op = 'd', before_data, after_data), 'num_nulls')) AS num_nulls,
  if(JSONHas(if(op = 'd', before_data, after_data), 'NUM_BUCKETS'), JSONExtractString(if(op = 'd', before_data, after_data), 'NUM_BUCKETS'), JSONExtractString(if(op = 'd', before_data, after_data), 'num_buckets')) AS num_buckets,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LAST_ANALYZED'), JSONExtractString(if(op = 'd', before_data, after_data), 'LAST_ANALYZED'), JSONExtractString(if(op = 'd', before_data, after_data), 'last_analyzed')) AS last_analyzed,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SAMPLE_SIZE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SAMPLE_SIZE'), JSONExtractString(if(op = 'd', before_data, after_data), 'sample_size')) AS sample_size,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CHARACTER_SET_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'CHARACTER_SET_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'character_set_name')) AS character_set_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CHAR_COL_DECL_LENGTH'), JSONExtractString(if(op = 'd', before_data, after_data), 'CHAR_COL_DECL_LENGTH'), JSONExtractString(if(op = 'd', before_data, after_data), 'char_col_decl_length')) AS char_col_decl_length,
  if(JSONHas(if(op = 'd', before_data, after_data), 'GLOBAL_STATS'), JSONExtractString(if(op = 'd', before_data, after_data), 'GLOBAL_STATS'), JSONExtractString(if(op = 'd', before_data, after_data), 'global_stats')) AS global_stats,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USER_STATS'), JSONExtractString(if(op = 'd', before_data, after_data), 'USER_STATS'), JSONExtractString(if(op = 'd', before_data, after_data), 'user_stats')) AS user_stats,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AVG_COL_LEN'), JSONExtractString(if(op = 'd', before_data, after_data), 'AVG_COL_LEN'), JSONExtractString(if(op = 'd', before_data, after_data), 'avg_col_len')) AS avg_col_len,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CHAR_LENGTH'), JSONExtractString(if(op = 'd', before_data, after_data), 'CHAR_LENGTH'), JSONExtractString(if(op = 'd', before_data, after_data), 'char_length')) AS char_length,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CHAR_USED'), JSONExtractString(if(op = 'd', before_data, after_data), 'CHAR_USED'), JSONExtractString(if(op = 'd', before_data, after_data), 'char_used')) AS char_used,
  if(JSONHas(if(op = 'd', before_data, after_data), 'V80_FMT_IMAGE'), JSONExtractString(if(op = 'd', before_data, after_data), 'V80_FMT_IMAGE'), JSONExtractString(if(op = 'd', before_data, after_data), 'v80_fmt_image')) AS v80_fmt_image,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DATA_UPGRADED'), JSONExtractString(if(op = 'd', before_data, after_data), 'DATA_UPGRADED'), JSONExtractString(if(op = 'd', before_data, after_data), 'data_upgraded')) AS data_upgraded,
  if(JSONHas(if(op = 'd', before_data, after_data), 'HISTOGRAM'), JSONExtractString(if(op = 'd', before_data, after_data), 'HISTOGRAM'), JSONExtractString(if(op = 'd', before_data, after_data), 'histogram')) AS histogram,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'temp_user_tab_columns'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
