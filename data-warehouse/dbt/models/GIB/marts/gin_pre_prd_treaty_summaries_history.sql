-- source: stg_gin_pre_prd_treaty_summaries  pk: pprts_code
SELECT
  pprts_code,
  pprts_rei_code,
  pprts_trt_code,
  pprts_ta_code,
  pprts_uw_year,
  pprts_fiscal_year,
  pprts_fiscal_month,
  pprts_scl_code,
  pprts_ceded_premium,
  pprts_rein_comm,
  pprts_prem_tax,
  pprts_rein_prem_tax,
  pprts_reserve_retained,
  pprts_reserve_released,
  pprts_reserve_int,
  pprts_interest_tax,
  pprts_claims_incurred,
  pprts_claims_paid,
  pprts_mgt_expense_amt,
  pprts_trs_code,
  pprts_trs_sht_desc,
  pprts_as_code,
  pprts_pdp_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pprts_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_pre_prd_treaty_summaries') }}
ORDER BY pprts_code, valid_from
