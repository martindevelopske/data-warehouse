-- source: stg_tqc_sys_report_modules  pk: srm_code
SELECT
  srm_code,
  srm_name,
  srm_desc,
  srm_sys_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY srm_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_sys_report_modules') }}
ORDER BY srm_code, valid_from
