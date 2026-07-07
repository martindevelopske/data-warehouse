-- source: GIB.tq_gis.gin_pre_prd_treaty_summaries  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pprts_code') AS pprts_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pprts_rei_code') AS pprts_rei_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pprts_trt_code') AS pprts_trt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pprts_ta_code') AS pprts_ta_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pprts_uw_year') AS pprts_uw_year,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pprts_fiscal_year') AS pprts_fiscal_year,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pprts_fiscal_month') AS pprts_fiscal_month,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pprts_scl_code') AS pprts_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pprts_ceded_premium') AS pprts_ceded_premium,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pprts_rein_comm') AS pprts_rein_comm,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pprts_prem_tax') AS pprts_prem_tax,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pprts_rein_prem_tax') AS pprts_rein_prem_tax,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pprts_reserve_retained') AS pprts_reserve_retained,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pprts_reserve_released') AS pprts_reserve_released,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pprts_reserve_int') AS pprts_reserve_int,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pprts_interest_tax') AS pprts_interest_tax,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pprts_claims_incurred') AS pprts_claims_incurred,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pprts_claims_paid') AS pprts_claims_paid,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pprts_mgt_expense_amt') AS pprts_mgt_expense_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pprts_trs_code') AS pprts_trs_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pprts_trs_sht_desc') AS pprts_trs_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pprts_as_code') AS pprts_as_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pprts_pdp_code') AS pprts_pdp_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_pre_prd_treaty_summaries'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
