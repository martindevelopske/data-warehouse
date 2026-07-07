-- source: GIB.tq_gis.gin_clm_facre_reserve_ceded  topic: GIB_tq_gis_low
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cfrc_code') AS cfrc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cfrc_fc_code') AS cfrc_fc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cfrc_cmb_claim_no') AS cfrc_cmb_claim_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cfrc_agnt_agent_code') AS cfrc_agnt_agent_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cfrc_agent_sht_desc') AS cfrc_agent_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cfrc_amount') AS cfrc_amount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cfrc_uwyr') AS cfrc_uwyr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cfrc_rate') AS cfrc_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cfrc_acpr_code') AS cfrc_acpr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cfrc_acpr_sht_desc') AS cfrc_acpr_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cfrc_pol_batch_no') AS cfrc_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cfrc_scl_code') AS cfrc_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cfrc_pol_cur_code') AS cfrc_pol_cur_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cfrc_pol_cur_symbol') AS cfrc_pol_cur_symbol,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cfrc_clmrev_code') AS cfrc_clmrev_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cfrc_ggt_trans_no') AS cfrc_ggt_trans_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cfrc_amount_bcur') AS cfrc_amount_bcur,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cfrc_facre_type') AS cfrc_facre_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_low
WHERE source_table = 'gin_clm_facre_reserve_ceded'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
