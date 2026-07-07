-- source: GIB.tq_gis.gin_quick_quot_taxes  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qqtt_code') AS qqtt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qqtt_qqtn_code') AS qqtt_qqtn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qqtt_trac_trnt_code') AS qqtt_trac_trnt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qqtt_rate') AS qqtt_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qqtt_tax_amt') AS qqtt_tax_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qqtt_rate_type') AS qqtt_rate_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qqtt_rate_desc') AS qqtt_rate_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qqtt_trnt_renewal_endos') AS qqtt_trnt_renewal_endos,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qqtt_taxr_code') AS qqtt_taxr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qqtt_tl_lvl_code') AS qqtt_tl_lvl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qqtt_tax_type') AS qqtt_tax_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qqtt_risk_prod_level') AS qqtt_risk_prod_level,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qqtt_taxr_scl_code') AS qqtt_taxr_scl_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_quick_quot_taxes'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
