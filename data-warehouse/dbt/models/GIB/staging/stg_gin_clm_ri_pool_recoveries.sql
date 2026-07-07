-- source: GIB.tq_gis.gin_clm_ri_pool_recoveries  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crpr_code') AS crpr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'crpr_cmb_claim_no') AS crpr_cmb_claim_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crpr_uwyr') AS crpr_uwyr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crpr_rate') AS crpr_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crpr_amt')  AS crpr_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crpr_pol_batch_no') AS crpr_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crpr_scl_code') AS crpr_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crpr_ipu_code') AS crpr_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crpr_cur_code') AS crpr_cur_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'crpr_cur_sysmbol') AS crpr_cur_sysmbol,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crpr_ggt_tran_no') AS crpr_ggt_tran_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'crpr_ggt_trans_dt') AS crpr_ggt_trans_dt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crpr_crpc_code') AS crpr_crpc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crpr_clmp_code') AS crpr_clmp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crpr_trt_cur_code') AS crpr_trt_cur_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crpr_amount_bcur') AS crpr_amount_bcur,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_clm_ri_pool_recoveries'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
