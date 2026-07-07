-- source: GIB.tq_gis.gin_treaty_summaries  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ts_code')   AS ts_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ts_rei_code') AS ts_rei_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ts_trt_code') AS ts_trt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ts_ta_code') AS ts_ta_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ts_uw_year') AS ts_uw_year,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ts_tran_date') AS ts_tran_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ts_cumm_ceded_premium') AS ts_cumm_ceded_premium,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ts_cumm_ceded_claims') AS ts_cumm_ceded_claims,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ts_cumm_claims_paid') AS ts_cumm_claims_paid,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ts_cumm_prem_tax') AS ts_cumm_prem_tax,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ts_cumm_rein_prem_tax') AS ts_cumm_rein_prem_tax,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ts_entry_claim_amt') AS ts_entry_claim_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ts_entry_prem_amt') AS ts_entry_prem_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ts_entry_portfolio_loss') AS ts_entry_portfolio_loss,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ts_withdrawal_prem_amt') AS ts_withdrawal_prem_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ts_withdrawal_claim_amt') AS ts_withdrawal_claim_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ts_withdrawal_profit_loss') AS ts_withdrawal_profit_loss,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ts_mgt_expense_amt') AS ts_mgt_expense_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ts_cumm_rein_comm') AS ts_cumm_rein_comm,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ts_fiscal_year') AS ts_fiscal_year,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ts_trs_code') AS ts_trs_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ts_trs_sht_desc') AS ts_trs_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ts_as_code') AS ts_as_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ts_reserve_retained') AS ts_reserve_retained,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ts_reserve_released') AS ts_reserve_released,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ts_interest_tax') AS ts_interest_tax,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ts_interest') AS ts_interest,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ts_profit_comm') AS ts_profit_comm,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ts_net_profit_comm') AS ts_net_profit_comm,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ts_scl_code') AS ts_scl_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_treaty_summaries'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
