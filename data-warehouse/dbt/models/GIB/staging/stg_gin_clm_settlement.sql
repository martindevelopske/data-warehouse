-- source: GIB.tq_gis.gin_clm_settlement  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clse_cpmt_code') AS clse_cpmt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clse_cmb_claim_no') AS clse_cmb_claim_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clse_pay_amt') AS clse_pay_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clse_pay_remarks') AS clse_pay_remarks,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clse_reg_clmt_code') AS clse_reg_clmt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clse_per_code') AS clse_per_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_clm_settlement'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
