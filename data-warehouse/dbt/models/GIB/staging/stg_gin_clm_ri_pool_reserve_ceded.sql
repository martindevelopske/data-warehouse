-- source: GIB.tq_gis.gin_clm_ri_pool_reserve_ceded  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crprc_code') AS crprc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'crprc_cmb_claim_no') AS crprc_cmb_claim_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crprc_uwyr') AS crprc_uwyr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crprc_rate') AS crprc_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crprc_pol_batch_no') AS crprc_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crprc_scl_code') AS crprc_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crprc_ipu_code') AS crprc_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crprc_clmrev_code') AS crprc_clmrev_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crprc_ggt_trans_no') AS crprc_ggt_trans_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crprc_cur_code') AS crprc_cur_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'crprc_cur_symbol') AS crprc_cur_symbol,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crprc_amt') AS crprc_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crprc_prprd_code') AS crprc_prprd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crprc_crpc_code') AS crprc_crpc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crprc_clmp_code') AS crprc_clmp_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_clm_ri_pool_reserve_ceded'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
