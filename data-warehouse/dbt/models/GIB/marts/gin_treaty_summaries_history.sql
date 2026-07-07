-- source: stg_gin_treaty_summaries  pk: ts_code
SELECT
  ts_code,
  ts_rei_code,
  ts_trt_code,
  ts_ta_code,
  ts_uw_year,
  ts_tran_date,
  ts_cumm_ceded_premium,
  ts_cumm_ceded_claims,
  ts_cumm_claims_paid,
  ts_cumm_prem_tax,
  ts_cumm_rein_prem_tax,
  ts_entry_claim_amt,
  ts_entry_prem_amt,
  ts_entry_portfolio_loss,
  ts_withdrawal_prem_amt,
  ts_withdrawal_claim_amt,
  ts_withdrawal_profit_loss,
  ts_mgt_expense_amt,
  ts_cumm_rein_comm,
  ts_fiscal_year,
  ts_trs_code,
  ts_trs_sht_desc,
  ts_as_code,
  ts_reserve_retained,
  ts_reserve_released,
  ts_interest_tax,
  ts_interest,
  ts_profit_comm,
  ts_net_profit_comm,
  ts_scl_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ts_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_treaty_summaries') }}
ORDER BY ts_code, valid_from
