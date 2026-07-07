-- source: stg_tex_schedules  pk: awrd_code
SELECT
  awrd_code,
  awrd_brk_id,
  awrd_column_names,
  awrd_column_values,
  awrd_ipu_code,
  awrd_table_name,
  awrd_table_prefix,
  awrd_table_seq,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY awrd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tex_schedules') }}
ORDER BY awrd_code, valid_from
