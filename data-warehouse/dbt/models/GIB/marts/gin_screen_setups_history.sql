-- source: stg_gin_screen_setups  pk: scr_code
SELECT
  scr_code,
  scr_name,
  scr_data_sets,
  scr_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY scr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_screen_setups') }}
ORDER BY scr_code, valid_from
