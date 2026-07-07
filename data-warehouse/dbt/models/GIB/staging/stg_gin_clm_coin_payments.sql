-- source: GIB.tq_gis.gin_clm_coin_payments  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ccop_code') AS ccop_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ccop_cmb_claim_no') AS ccop_cmb_claim_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ccop_agnt_agent_code') AS ccop_agnt_agent_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ccop_cpv_voucher_no') AS ccop_cpv_voucher_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ccop_agent_sht_desc') AS ccop_agent_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ccop_amount') AS ccop_amount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ccop_rate') AS ccop_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ccop_ggt_trans_no') AS ccop_ggt_trans_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ccop_amount_bcur') AS ccop_amount_bcur,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ccop_authorised') AS ccop_authorised,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ccop_authorised_by') AS ccop_authorised_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ccop_authorised_dt') AS ccop_authorised_dt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_clm_coin_payments'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
