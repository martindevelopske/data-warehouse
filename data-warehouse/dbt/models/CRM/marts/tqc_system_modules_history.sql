-- source: stg_tqc_system_modules  pk: tsm_code
SELECT
  tsm_code,
  tsm_sht_desc,
  tsm_desc,
  tsm_sys_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tsm_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_system_modules') }}
ORDER BY tsm_code, valid_from
