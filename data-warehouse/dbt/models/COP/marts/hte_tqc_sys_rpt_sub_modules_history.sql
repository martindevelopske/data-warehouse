-- source: stg_hte_tqc_sys_rpt_sub_modules  pk: rn_
SELECT
  rn_,
  rsm_code,
  rsm_srm_code,
  rsm_name,
  rsm_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rn_ ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_hte_tqc_sys_rpt_sub_modules') }}
ORDER BY rn_, valid_from
