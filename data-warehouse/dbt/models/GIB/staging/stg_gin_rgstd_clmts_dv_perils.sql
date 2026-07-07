-- source: GIB.tq_gis.gin_rgstd_clmts_dv_perils  topic: GIB_tq_gis_medium
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rgcdp_code') AS rgcdp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rgcdp_rgcd_code') AS rgcdp_rgcd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rgcdp_clmp_code') AS rgcdp_clmp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rgcdp_amount') AS rgcdp_amount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rgcdp_liability_accepted') AS rgcdp_liability_accepted,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rgcdp_liab_accepted_date') AS rgcdp_liab_accepted_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rgcdp_liab_conditional') AS rgcdp_liab_conditional,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rgcdp_cil') AS rgcdp_cil,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rgcdp_cil_val_type') AS rgcdp_cil_val_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rgcdp_cil_rate') AS rgcdp_cil_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rgcdp_cil_amount') AS rgcdp_cil_amount,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_medium
WHERE source_table = 'gin_rgstd_clmts_dv_perils'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
