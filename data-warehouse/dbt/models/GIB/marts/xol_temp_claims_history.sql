-- source: stg_xol_temp_claims  pk: cpv_cmb_claim_no
SELECT
  cpv_cmb_claim_no,
  cmb_uw_year,
  cmb_scl_code,
  trnscnt,
  cpv_amount,
  cpv_comp_retention,
  clmr_amount,
  net_paid,
  xols_deductible_limit,
  expected_xol,
  cpv_xol_amount,
  clmr_xol_amount,
  xol_diffrence,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cpv_cmb_claim_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_xol_temp_claims') }}
ORDER BY cpv_cmb_claim_no, valid_from
