-- source: GIB.tq_gis.gin_coinsurers_loading  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cnl_code')  AS cnl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cnl_pol_policy_no') AS cnl_pol_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cnl_pol_ren_endos_no') AS cnl_pol_ren_endos_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cnl_pol_batch_no') AS cnl_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cnl_agn_code') AS cnl_agn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cnl_agn_sht_desc') AS cnl_agn_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cnl_aga_code') AS cnl_aga_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cnl_aga_sht_desc') AS cnl_aga_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cnl_leader') AS cnl_leader,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cnl_percentage') AS cnl_percentage,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cnl_compute_fee') AS cnl_compute_fee,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cnl_fee_rate') AS cnl_fee_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cnl_fee_amt') AS cnl_fee_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cnl_policy_no') AS cnl_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cnl_commission_allowed') AS cnl_commission_allowed,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cnl_commission_rate') AS cnl_commission_rate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cnl_transferred') AS cnl_transferred,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cnl_remarks') AS cnl_remarks,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_coinsurers_loading'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
