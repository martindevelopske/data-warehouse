-- source: stg_tqc_sys_err_modules  pk: serrm_code
SELECT
  serrm_code,
  serrm_sys_code,
  serrm_module,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY serrm_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_sys_err_modules') }}
ORDER BY serrm_code, valid_from
