-- source: stg_temp_user_tab_columns  pk: table_name
SELECT
  table_name,
  column_name,
  data_type,
  data_type_mod,
  data_type_owner,
  data_length,
  data_precision,
  data_scale,
  nullable,
  column_id,
  default_length,
  data_default,
  num_distinct,
  low_value,
  high_value,
  density,
  num_nulls,
  num_buckets,
  last_analyzed,
  sample_size,
  character_set_name,
  char_col_decl_length,
  global_stats,
  user_stats,
  avg_col_len,
  char_length,
  char_used,
  v80_fmt_image,
  data_upgraded,
  histogram,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY table_name ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_temp_user_tab_columns') }}
ORDER BY table_name, valid_from
