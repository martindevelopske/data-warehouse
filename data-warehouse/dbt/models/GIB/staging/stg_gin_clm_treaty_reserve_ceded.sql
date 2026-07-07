-- source: GIB.tq_gis.gin_clm_treaty_reserve_ceded  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctrc_code') AS ctrc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctrc_rei_code') AS ctrc_rei_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ctrc_cmb_claim_no') AS ctrc_cmb_claim_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctrc_trt_amt_pcur') AS ctrc_trt_amt_pcur,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctrc_trt_amt_tcur') AS ctrc_trt_amt_tcur,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctrc_uwyr') AS ctrc_uwyr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctrc_rate') AS ctrc_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctrc_acpr_code') AS ctrc_acpr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ctrc_acpr_sht_desc') AS ctrc_acpr_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctrc_pol_batch_no') AS ctrc_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctrc_scl_code') AS ctrc_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctrc_pol_cur_code') AS ctrc_pol_cur_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctrc_trt_cur_code') AS ctrc_trt_cur_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ctrc_pol_cur_symbol') AS ctrc_pol_cur_symbol,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ctrc_trt_cur_symbol') AS ctrc_trt_cur_symbol,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctrc_trs_code') AS ctrc_trs_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctrc_clmrev_code') AS ctrc_clmrev_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ctrc_rei_trs_sht_desc') AS ctrc_rei_trs_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctrc_ggt_trans_no') AS ctrc_ggt_trans_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_clm_treaty_reserve_ceded'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
