-- source: GIB.tq_gis.gin_clm_exp_settlement  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clese_cpmt_code') AS clese_cpmt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clese_cmb_claim_no') AS clese_cmb_claim_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clese_cra_code') AS clese_cra_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clese_pay_amt') AS clese_pay_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clese_pay_remarks') AS clese_pay_remarks,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clese_apco_code') AS clese_apco_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_clm_exp_settlement'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
