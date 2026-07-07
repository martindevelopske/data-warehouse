-- source: GIB.tq_gis.gin_claim_xol_treaty_details  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cxtd_code') AS cxtd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cxtd_xols_code') AS cxtd_xols_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cxtd_clm_no') AS cxtd_clm_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cxtd_amount') AS cxtd_amount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cxtd_scl_code') AS cxtd_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cxtd_eve_code') AS cxtd_eve_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cxtd_eve_sht_desc') AS cxtd_eve_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cxtd_amt_to_cede') AS cxtd_amt_to_cede,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cxtd_date') AS cxtd_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cxtd_xas_code') AS cxtd_xas_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cxtd_xol_code') AS cxtd_xol_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cxtd_excess_amt') AS cxtd_excess_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cxtd_authorized') AS cxtd_authorized,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cxtd_date_auth') AS cxtd_date_auth,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cxtd_clm_year') AS cxtd_clm_year,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cxtd_prev_code') AS cxtd_prev_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cxtd_status') AS cxtd_status,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cxtd_comp_ret_amt') AS cxtd_comp_ret_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cxtd_cxd_code') AS cxtd_cxd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cxtd_ggt_trans_no') AS cxtd_ggt_trans_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cxtd_amt_to_cede_use') AS cxtd_amt_to_cede_use,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_claim_xol_treaty_details'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
