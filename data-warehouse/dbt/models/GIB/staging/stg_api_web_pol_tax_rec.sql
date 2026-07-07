-- source: GIB.tq_gis.api_web_pol_tax_rec  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'poltx_code') AS poltx_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'poltx_polw_id') AS poltx_polw_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'poltx_trac_trnt_code') AS poltx_trac_trnt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'poltx_pol_policy_no') AS poltx_pol_policy_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'poltx_rate') AS poltx_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'poltx_endos_diff_amt') AS poltx_endos_diff_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'poltx_tl_lvl_code') AS poltx_tl_lvl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'poltx_rate_type') AS poltx_rate_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'poltx_rate_desc') AS poltx_rate_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'poltx_risk_pol_level') AS poltx_risk_pol_level,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'poltx_polw_code') AS poltx_polw_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'api_web_pol_tax_rec'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
