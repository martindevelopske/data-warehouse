-- source: stg_gin_xol_premium_summary  pk: xps_code
SELECT
  xps_code,
  xps_scl_code,
  xps_policy_no,
  xps_gross_prem,
  xps_prop_trt_prem,
  xps_net_retention_prem,
  xps_year,
  xps_date,
  xps_xas_code,
  xps_ggt_trans_no,
  xps_xols_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY xps_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_xol_premium_summary') }}
ORDER BY xps_code, valid_from
