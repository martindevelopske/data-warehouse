-- source: GIB.tq_gis.gin_claim_treaty_cessions  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctrtc_code') AS ctrtc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctrtc_rei_code') AS ctrtc_rei_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ctrtc_cmb_claim_no') AS ctrtc_cmb_claim_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctrtc_uwyr') AS ctrtc_uwyr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctrtc_rate') AS ctrtc_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctrtc_pol_batch_no') AS ctrtc_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctrtc_scl_code') AS ctrtc_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctrtc_pol_cur_code') AS ctrtc_pol_cur_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctrtc_trt_cur_code') AS ctrtc_trt_cur_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ctrtc_pol_cur_symbol') AS ctrtc_pol_cur_symbol,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ctrtc_trt_cur_symbol') AS ctrtc_trt_cur_symbol,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctrtc_trs_code') AS ctrtc_trs_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ctrtc_rei_trs_sht_desc') AS ctrtc_rei_trs_sht_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_claim_treaty_cessions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
