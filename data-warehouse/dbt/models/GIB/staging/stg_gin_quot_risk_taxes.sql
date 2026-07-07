-- source: GIB.tq_gis.gin_quot_risk_taxes  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qrt_code')  AS qrt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qrt_qpt_code') AS qrt_qpt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qrt_qr_code') AS qrt_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qrt_quot_code') AS qrt_quot_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qrt_trac_trnt_code') AS qrt_trac_trnt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qrt_rate')  AS qrt_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qrt_tax_amt') AS qrt_tax_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qrt_rate_type') AS qrt_rate_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qrt_rate_desc') AS qrt_rate_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qrt_taxr_code') AS qrt_taxr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qrt_tl_lvl_code') AS qrt_tl_lvl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qrt_tax_type') AS qrt_tax_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_quot_risk_taxes'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
