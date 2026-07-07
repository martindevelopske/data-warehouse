-- source: GIB.tq_gis.gin_web_quot_product_taxes  topic: GIB_tq_gis_low
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qpt_code')  AS qpt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qpt_qp_code') AS qpt_qp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qpt_quot_code') AS qpt_quot_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qpt_trac_trnt_code') AS qpt_trac_trnt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qpt_rate')  AS qpt_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qpt_tax_amt') AS qpt_tax_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qpt_rate_type') AS qpt_rate_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qpt_rate_desc') AS qpt_rate_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qpt_trnt_renewal_endos') AS qpt_trnt_renewal_endos,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qpt_taxr_code') AS qpt_taxr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qpt_tl_lvl_code') AS qpt_tl_lvl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qpt_tax_type') AS qpt_tax_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qpt_risk_prod_level') AS qpt_risk_prod_level,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qpt_taxr_scl_code') AS qpt_taxr_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qpt_qr_code') AS qpt_qr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qpt_optional') AS qpt_optional,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qpt_apply_cl') AS qpt_apply_cl,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_low
WHERE source_table = 'gin_web_quot_product_taxes'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
