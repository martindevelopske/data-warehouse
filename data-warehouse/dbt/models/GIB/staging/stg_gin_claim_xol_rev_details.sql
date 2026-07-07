-- source: GIB.tq_gis.gin_claim_xol_rev_details  topic: GIB_tq_gis_low
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cxrd_code') AS cxrd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cxrd_xols_code') AS cxrd_xols_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cxrd_clm_no') AS cxrd_clm_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cxrd_amount') AS cxrd_amount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cxrd_scl_code') AS cxrd_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cxrd_eve_code') AS cxrd_eve_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cxrd_eve_sht_desc') AS cxrd_eve_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cxrd_amt_to_cede') AS cxrd_amt_to_cede,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cxrd_date') AS cxrd_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cxrd_xas_code') AS cxrd_xas_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cxrd_xol_code') AS cxrd_xol_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cxrd_excess_amt') AS cxrd_excess_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cxrd_authorized') AS cxrd_authorized,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cxrd_date_auth') AS cxrd_date_auth,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cxrd_clm_year') AS cxrd_clm_year,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cxrd_prev_code') AS cxrd_prev_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cxrd_status') AS cxrd_status,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cxrd_comp_ret_amt') AS cxrd_comp_ret_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cxrd_cxr_code') AS cxrd_cxr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cxrd_ggt_trans_no') AS cxrd_ggt_trans_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_low
WHERE source_table = 'gin_claim_xol_rev_details'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
