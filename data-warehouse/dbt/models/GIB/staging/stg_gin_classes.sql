-- source: GIB.tq_gis.gin_classes  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cla_code')  AS cla_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cla_descn') AS cla_descn,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cla_wef')  AS cla_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cla_wet')  AS cla_wet,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cla_crg_code') AS cla_crg_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cla_claim_crg_code') AS cla_claim_crg_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cla_rein_crg_code') AS cla_rein_crg_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cla_sht_desc') AS cla_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cla_max_pol_accum_limit') AS cla_max_pol_accum_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cla_max_insured_accum_limit') AS cla_max_insured_accum_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'param_org_code') AS param_org_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_classes'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
