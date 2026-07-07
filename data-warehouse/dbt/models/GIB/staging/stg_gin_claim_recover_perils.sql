-- source: GIB.tq_gis.gin_claim_recover_perils  topic: GIB_tq_gis_low
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crper_clmr_code') AS crper_clmr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crper_per_code') AS crper_per_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crper_reg_clmt_code') AS crper_reg_clmt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'crper_reg_clmt_type') AS crper_reg_clmt_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crper_amt') AS crper_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'crper_per_pt_sht_desc') AS crper_per_pt_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'crper_type') AS crper_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'crper_per_desc') AS crper_per_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crper_total_amount') AS crper_total_amount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crper_amt_bcur') AS crper_amt_bcur,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crper_total_amount_bcur') AS crper_total_amount_bcur,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crper_clmp_code') AS crper_clmp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crper_code') AS crper_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crper_vat_amt') AS crper_vat_amt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_low
WHERE source_table = 'gin_claim_recover_perils'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
