-- source: GIB.tq_gis.gin_claim_xol_excess_details  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cxed_code') AS cxed_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cxed_xols_code') AS cxed_xols_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cxed_clm_no') AS cxed_clm_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cxed_amount') AS cxed_amount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cxed_scl_code') AS cxed_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cxed_eve_code') AS cxed_eve_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cxed_eve_sht_desc') AS cxed_eve_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cxed_amt_to_cede') AS cxed_amt_to_cede,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cxed_date') AS cxed_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cxed_xas_code') AS cxed_xas_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cxed_xol_code') AS cxed_xol_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cxed_excess_amt') AS cxed_excess_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cxed_authorized') AS cxed_authorized,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cxed_date_auth') AS cxed_date_auth,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cxed_clm_year') AS cxed_clm_year,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cxed_prev_code') AS cxed_prev_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cxed_status') AS cxed_status,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cxed_comp_ret_amt') AS cxed_comp_ret_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cxed_cxr_code') AS cxed_cxr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cxed_ggt_trans_no') AS cxed_ggt_trans_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_claim_xol_excess_details'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
