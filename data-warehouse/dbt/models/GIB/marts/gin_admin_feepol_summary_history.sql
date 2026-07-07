-- source: stg_gin_admin_feepol_summary  pk: afps_code
SELECT
  afps_code,
  afps_adf_code,
  afps_pol_policy_no,
  afps_share_amt,
  afps_share_balance,
  afps_adp_code,
  afps_rde_code,
  afps_cancelled,
  afps_rct_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY afps_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_admin_feepol_summary') }}
ORDER BY afps_code, valid_from
