-- source: GIB.tq_gis.gin_clm_transactions  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crev_rev_code') AS crev_rev_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'crev_rev_date') AS crev_rev_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'crev_rev_type') AS crev_rev_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crev_per_pt_code') AS crev_per_pt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'crev_per_pt_sht_desc') AS crev_per_pt_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'crev_peril_type') AS crev_peril_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crev_reserve_amt') AS crev_reserve_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'crev_cmb_claim_no') AS crev_cmb_claim_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crev_acpr_code') AS crev_acpr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'crev_acpr_sht_desc') AS crev_acpr_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crev_outstanding_per_peril') AS crev_outstanding_per_peril,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crev_outstanding_per_claim') AS crev_outstanding_per_claim,
  JSONExtractString(if(op = 'd', before_data, after_data), 'crev_remarks') AS crev_remarks,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_clm_transactions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
