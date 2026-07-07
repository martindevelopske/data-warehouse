-- source: GIB.tq_gis.gin_web_coinsurers  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'coin_agnt_agent_code') AS coin_agnt_agent_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'coin_agnt_sht_desc') AS coin_agnt_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'coin_gl_code') AS coin_gl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'coin_lead') AS coin_lead,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'coin_perct') AS coin_perct,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'coin_prem') AS coin_prem,
  JSONExtractString(if(op = 'd', before_data, after_data), 'coin_alp_proposal_no') AS coin_alp_proposal_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'coin_pol_policy_no') AS coin_pol_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'coin_pol_ren_endos_no') AS coin_pol_ren_endos_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'coin_pol_batch_no') AS coin_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'coin_fee_rate') AS coin_fee_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'coin_fee_amt') AS coin_fee_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'coin_prem_tax') AS coin_prem_tax,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'coin_duties') AS coin_duties,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'coin_si')   AS coin_si,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'coin_annual_prem') AS coin_annual_prem,
  JSONExtractString(if(op = 'd', before_data, after_data), 'coin_coinsurers_polno') AS coin_coinsurers_polno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'coin_force_sf_compute') AS coin_force_sf_compute,
  JSONExtractString(if(op = 'd', before_data, after_data), 'coin_fee_type') AS coin_fee_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'coin_commission') AS coin_commission,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'coin_whtx') AS coin_whtx,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_batch_no') AS pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'coin_name') AS coin_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_coinsurers'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
