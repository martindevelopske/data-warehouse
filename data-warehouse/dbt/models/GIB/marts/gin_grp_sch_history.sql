-- source: stg_gin_grp_sch  pk: grp_code
SELECT
  grp_code,
  grp_ipu_code,
  grp_desc,
  grp_no_emp,
  grp_annual_earnings,
  grp_qr_code,
  grp_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY grp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_grp_sch') }}
ORDER BY grp_code, valid_from
