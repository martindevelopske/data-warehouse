-- source: GIB.tq_gis.gin_agency_web_pol_tax_rec  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'awtx_code') AS awtx_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'awtx_polw_id') AS awtx_polw_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'awtx_trac_trnt_code') AS awtx_trac_trnt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'awtx_pol_policy_no') AS awtx_pol_policy_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'awtx_rate') AS awtx_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'awtx_endos_diff_amt') AS awtx_endos_diff_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'awtx_tl_lvl_code') AS awtx_tl_lvl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'awtx_rate_type') AS awtx_rate_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'awtx_rate_desc') AS awtx_rate_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'awtx_risk_pol_level') AS awtx_risk_pol_level,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_agency_web_pol_tax_rec'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
