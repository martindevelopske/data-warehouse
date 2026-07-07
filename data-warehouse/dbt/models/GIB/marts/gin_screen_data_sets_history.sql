-- source: stg_gin_screen_data_sets  pk: dst_code
SELECT
  dst_code,
  dst_scr_code,
  dst_name,
  dst_levels,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY dst_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_screen_data_sets') }}
ORDER BY dst_code, valid_from
