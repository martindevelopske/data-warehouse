-- source: GIB.tq_gis.gin_clm_coin_recoveries  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ccorc_code') AS ccorc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ccorc_cmb_claim_no') AS ccorc_cmb_claim_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ccorc_agnt_agent_code') AS ccorc_agnt_agent_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ccorc_clmr_code') AS ccorc_clmr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ccorc_agent_sht_desc') AS ccorc_agent_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ccorc_amount') AS ccorc_amount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ccorc_rate') AS ccorc_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ccorc_ggt_trans_no') AS ccorc_ggt_trans_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ccorc_amount_bcur') AS ccorc_amount_bcur,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ccorc_authorised') AS ccorc_authorised,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ccorc_authorised_by') AS ccorc_authorised_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ccorc_authorised_dt') AS ccorc_authorised_dt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ccorc_vat_amount') AS ccorc_vat_amount,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_clm_coin_recoveries'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
