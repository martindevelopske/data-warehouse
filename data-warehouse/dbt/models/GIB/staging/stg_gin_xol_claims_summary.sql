-- source: GIB.tq_gis.gin_xol_claims_summary  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xcs_code')  AS xcs_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xcs_scl_code') AS xcs_scl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xcs_claim_no') AS xcs_claim_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xcs_net_os_amt') AS xcs_net_os_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xcs_net_paid_amt') AS xcs_net_paid_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xcs_tot_amt') AS xcs_tot_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xcs_year')  AS xcs_year,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xcs_date') AS xcs_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xcs_xas_code') AS xcs_xas_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xcs_ggt_trans_no') AS xcs_ggt_trans_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xcs_xols_code') AS xcs_xols_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_xol_claims_summary'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
