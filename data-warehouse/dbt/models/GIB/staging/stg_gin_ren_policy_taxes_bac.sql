-- source: GIB.tq_gis.gin_ren_policy_taxes_bac  topic: GIB_tq_gis_reference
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
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_ren_policy_taxes_bac'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
