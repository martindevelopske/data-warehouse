-- source: GIB.tq_gis.gin_vchr_report_cases  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'vchrc_cmb_claim_no') AS vchrc_cmb_claim_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vchrc_voucher_no') AS vchrc_voucher_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vchrc_claimant_code') AS vchrc_claimant_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vchrc_cor_code') AS vchrc_cor_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vchrc_case_no') AS vchrc_case_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vchrc_amount') AS vchrc_amount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vchrc_date') AS vchrc_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_vchr_report_cases'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
