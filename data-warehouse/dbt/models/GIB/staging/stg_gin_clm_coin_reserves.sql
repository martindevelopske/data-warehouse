-- source: GIB.tq_gis.gin_clm_coin_reserves  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ccor_code') AS ccor_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ccor_cmb_claim_no') AS ccor_cmb_claim_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ccor_agnt_agent_code') AS ccor_agnt_agent_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ccor_agent_sht_desc') AS ccor_agent_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ccor_amount') AS ccor_amount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ccor_rate') AS ccor_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ccor_ggt_trans_no') AS ccor_ggt_trans_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ccor_amount_bcur') AS ccor_amount_bcur,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_clm_coin_reserves'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
