-- source: GIB.tq_gis.gin_prd_treaty_summaries  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prts_code') AS prts_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prts_rei_code') AS prts_rei_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prts_trt_code') AS prts_trt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prts_ta_code') AS prts_ta_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prts_uw_year') AS prts_uw_year,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prts_fiscal_year') AS prts_fiscal_year,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prts_fiscal_month') AS prts_fiscal_month,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prts_scl_code') AS prts_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prts_ceded_premium') AS prts_ceded_premium,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prts_rein_comm') AS prts_rein_comm,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prts_prem_tax') AS prts_prem_tax,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prts_rein_prem_tax') AS prts_rein_prem_tax,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prts_reserve_retained') AS prts_reserve_retained,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prts_reserve_released') AS prts_reserve_released,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prts_reserve_int') AS prts_reserve_int,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prts_interest_tax') AS prts_interest_tax,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prts_claims_incurred') AS prts_claims_incurred,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prts_claims_paid') AS prts_claims_paid,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prts_mgt_expense_amt') AS prts_mgt_expense_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prts_trs_code') AS prts_trs_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prts_trs_sht_desc') AS prts_trs_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prts_as_code') AS prts_as_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_prd_treaty_summaries'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
