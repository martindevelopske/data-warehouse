-- source: GIB.tq_gis.gin_class_treatiesbackup  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clt_ta_code') AS clt_ta_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clt_ta_sht_desc') AS clt_ta_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clt_scl_code') AS clt_scl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clt_wef')  AS clt_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clt_wet')  AS clt_wet,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clt_code')  AS clt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clt_as_code') AS clt_as_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clt_retention_limit') AS clt_retention_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clt_min_eml') AS clt_min_eml,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clt_fac_oblig_limit') AS clt_fac_oblig_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clt_insured_limit') AS clt_insured_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clt_claim_limit') AS clt_claim_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctl_fi_cede_rate') AS ctl_fi_cede_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clt_ri_prem_tax_rate') AS clt_ri_prem_tax_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clt_ri_prem_tax_div_fact') AS clt_ri_prem_tax_div_fact,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clt_ri_prem_tax_recvry_pct') AS clt_ri_prem_tax_recvry_pct,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_class_treatiesbackup'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
