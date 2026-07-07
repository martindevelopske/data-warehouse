-- source: GIB.tq_gis.gin_clm_treaty_part_recoveries  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctpr_code') AS ctpr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctpr_rei_code') AS ctpr_rei_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ctpr_cmb_claim_no') AS ctpr_cmb_claim_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctpr_trt_amt_pcur') AS ctpr_trt_amt_pcur,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctpr_trt_amt_tcur') AS ctpr_trt_amt_tcur,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctpr_uwyr') AS ctpr_uwyr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctpr_rate') AS ctpr_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctpr_acpr_code') AS ctpr_acpr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ctpr_acpr_sht_desc') AS ctpr_acpr_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctpr_pol_batch_no') AS ctpr_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctpr_scl_code') AS ctpr_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctpr_pol_cur_code') AS ctpr_pol_cur_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctpr_trt_cur_code') AS ctpr_trt_cur_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ctpr_pol_cur_symbol') AS ctpr_pol_cur_symbol,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ctpr_trt_cur_symbol') AS ctpr_trt_cur_symbol,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctpr_trs_code') AS ctpr_trs_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctpr_ctrtr_code') AS ctpr_ctrtr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctpr_agnt_agent_code') AS ctpr_agnt_agent_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ctpr_agent_sht_desc') AS ctpr_agent_sht_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_clm_treaty_part_recoveries'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
