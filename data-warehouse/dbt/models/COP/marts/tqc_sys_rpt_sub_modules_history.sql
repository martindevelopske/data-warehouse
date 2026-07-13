-- source: stg_tqc_sys_rpt_sub_modules  pk: rsm_code
SELECT
  rsm_code,
  rsm_name,
  rsm_desc,
  rsm_srm_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rsm_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_sys_rpt_sub_modules') }}
ORDER BY rsm_code, valid_from
