-- source: stg_gin_xol_claims_summary  pk: xcs_code
SELECT
  xcs_code,
  xcs_scl_code,
  xcs_claim_no,
  xcs_net_os_amt,
  xcs_net_paid_amt,
  xcs_tot_amt,
  xcs_year,
  xcs_date,
  xcs_xas_code,
  xcs_ggt_trans_no,
  xcs_xols_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY xcs_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_xol_claims_summary') }}
ORDER BY xcs_code, valid_from
