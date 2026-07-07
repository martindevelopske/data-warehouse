-- source: GIB.tq_gis.gin_clm_facre_recoveries  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cfrr_code') AS cfrr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cfrr_fc_code') AS cfrr_fc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cfrr_cmb_claim_no') AS cfrr_cmb_claim_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cfrc_agnt_agent_code') AS cfrc_agnt_agent_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cfrc_agent_sht_desc') AS cfrc_agent_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cfrr_amount') AS cfrr_amount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cfrr_uwyr') AS cfrr_uwyr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cfrr_rate') AS cfrr_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cfrr_acpr_code') AS cfrr_acpr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cfrr_acpr_sht_desc') AS cfrr_acpr_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cfrr_pol_batch_no') AS cfrr_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cfrr_scl_code') AS cfrr_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cfrr_pol_cur_code') AS cfrr_pol_cur_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cfrr_pol_cur_symbol') AS cfrr_pol_cur_symbol,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cfrr_ggt_trans_no') AS cfrr_ggt_trans_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cfrr_ggt_trans_date') AS cfrr_ggt_trans_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cfrr_amount_bcur') AS cfrr_amount_bcur,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cfrr_cpv_code') AS cfrr_cpv_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cfrr_clmr_code') AS cfrr_clmr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cfrr_drcr_no') AS cfrr_drcr_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cfrr_facre_type') AS cfrr_facre_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cfrr_trt_cur_code') AS cfrr_trt_cur_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cfrr_cpv_vchr_cur_code') AS cfrr_cpv_vchr_cur_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cfrr_cur_symbol') AS cfrr_cur_symbol,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cfrr_cur_rate') AS cfrr_cur_rate,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_clm_facre_recoveries'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
