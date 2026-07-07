-- source: stg_gin_prd_treaty_summaries  pk: prts_code
SELECT
  prts_code,
  prts_rei_code,
  prts_trt_code,
  prts_ta_code,
  prts_uw_year,
  prts_fiscal_year,
  prts_fiscal_month,
  prts_scl_code,
  prts_ceded_premium,
  prts_rein_comm,
  prts_prem_tax,
  prts_rein_prem_tax,
  prts_reserve_retained,
  prts_reserve_released,
  prts_reserve_int,
  prts_interest_tax,
  prts_claims_incurred,
  prts_claims_paid,
  prts_mgt_expense_amt,
  prts_trs_code,
  prts_trs_sht_desc,
  prts_as_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY prts_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_prd_treaty_summaries') }}
ORDER BY prts_code, valid_from
