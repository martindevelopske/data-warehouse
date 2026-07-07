-- source: GIB.tq_gis.gin_clm_treaty_recoveries  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctrtr_code') AS ctrtr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctrtr_rei_code') AS ctrtr_rei_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ctrtr_cmb_claim_no') AS ctrtr_cmb_claim_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctrtr_trt_amt_pcur') AS ctrtr_trt_amt_pcur,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctrtr_trt_amt_tcur') AS ctrtr_trt_amt_tcur,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctrtr_uwyr') AS ctrtr_uwyr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctrtr_rate') AS ctrtr_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctrtr_acpr_code') AS ctrtr_acpr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ctrtr_acpr_sht_desc') AS ctrtr_acpr_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctrtr_pol_batch_no') AS ctrtr_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctrtr_scl_code') AS ctrtr_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctrtr_pol_cur_code') AS ctrtr_pol_cur_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctrtr_trt_cur_code') AS ctrtr_trt_cur_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ctrtr_pol_cur_symbol') AS ctrtr_pol_cur_symbol,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ctrtr_trt_cur_symbol') AS ctrtr_trt_cur_symbol,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctrtr_trs_code') AS ctrtr_trs_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ctrtr__rei_trs_sht_desc') AS ctrtr__rei_trs_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctrtr_ggt_trans_no') AS ctrtr_ggt_trans_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ctrtr_ggt_trans_date') AS ctrtr_ggt_trans_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ctrtr_auth_dt') AS ctrtr_auth_dt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctrtr_cpv_code') AS ctrtr_cpv_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctrtr_clmr_code') AS ctrtr_clmr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ctrtr_drcr_no') AS ctrtr_drcr_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctrtr_cpv_vchr_cur_code') AS ctrtr_cpv_vchr_cur_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ctrtr_cur_symbol') AS ctrtr_cur_symbol,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctrtr_cur_rate') AS ctrtr_cur_rate,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_clm_treaty_recoveries'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
