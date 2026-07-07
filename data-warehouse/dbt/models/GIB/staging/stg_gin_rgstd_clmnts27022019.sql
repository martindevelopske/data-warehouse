-- source: GIB.tq_gis.gin_rgstd_clmnts27022019  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'reg_clmnt_date') AS reg_clmnt_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'reg_clmnt_amount') AS reg_clmnt_amount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'reg_cmb_claim_no') AS reg_cmb_claim_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'reg_cld_code') AS reg_cld_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'reg_clmt_code') AS reg_clmt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'reg_admissible_amt') AS reg_admissible_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'reg_claim_status') AS reg_claim_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'reg_third_party') AS reg_third_party,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'reg_balance') AS reg_balance,
  JSONExtractString(if(op = 'd', before_data, after_data), 'reg_ref_no') AS reg_ref_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'reg_case_no') AS reg_case_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'reg_claim_reason') AS reg_claim_reason,
  JSONExtractString(if(op = 'd', before_data, after_data), 'reg_div_status') AS reg_div_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'reg_div_no') AS reg_div_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'reg_comm_code') AS reg_comm_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'reg_payment_mode') AS reg_payment_mode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'reg_admit_liab_date') AS reg_admit_liab_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'reg_admit_liability') AS reg_admit_liability,
  JSONExtractString(if(op = 'd', before_data, after_data), 'reg_liability_admit_condtional') AS reg_liability_admit_condtional,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_rgstd_clmnts27022019'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
