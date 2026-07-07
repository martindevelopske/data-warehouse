-- source: GIB.tq_gis.gin_claim_rein_pool_cessions  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crpc_code') AS crpc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'crpc_cmb_claim_no') AS crpc_cmb_claim_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crpc_uwyr') AS crpc_uwyr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crpc_rate') AS crpc_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crpc_pol_batch_no') AS crpc_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crpc_scl_code') AS crpc_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crpc_pol_cur_code') AS crpc_pol_cur_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crpc_pool_cur_code') AS crpc_pool_cur_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'crpc_pol_cur_symbol') AS crpc_pol_cur_symbol,
  JSONExtractString(if(op = 'd', before_data, after_data), 'crpc_pool_cur_symbol') AS crpc_pool_cur_symbol,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crpc_prprd_code') AS crpc_prprd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crpc_scrpr_code') AS crpc_scrpr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crpc_ipu_code') AS crpc_ipu_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_claim_rein_pool_cessions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
