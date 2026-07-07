-- source: GIB.tq_gis.gin_policy_taxes  topic: GIB_tq_gis_medium
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ptx_trac_scl_code') AS ptx_trac_scl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ptx_trac_trnt_code') AS ptx_trac_trnt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ptx_pol_policy_no') AS ptx_pol_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ptx_pol_ren_endos_no') AS ptx_pol_ren_endos_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ptx_pol_batch_no') AS ptx_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ptx_rate')  AS ptx_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ptx_amount') AS ptx_amount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ptx_tl_lvl_code') AS ptx_tl_lvl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ptx_rate_type') AS ptx_rate_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ptx_rate_desc') AS ptx_rate_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ptx_endos_diff_amt') AS ptx_endos_diff_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ptx_tax_type') AS ptx_tax_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ptx_risk_pol_level') AS ptx_risk_pol_level,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ptx_coin_amount') AS ptx_coin_amount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ptx_coin_endos_diff_amt') AS ptx_coin_endos_diff_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ptx_trans_code') AS ptx_trans_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ptx_coin_other_client_chrgs') AS ptx_coin_other_client_chrgs,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ptx_override') AS ptx_override,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ptx_override_amt') AS ptx_override_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ptx_mandatory') AS ptx_mandatory,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_medium
WHERE source_table = 'gin_policy_taxes'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
