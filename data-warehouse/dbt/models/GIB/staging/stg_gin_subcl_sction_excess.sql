-- source: GIB.tq_gis.gin_subcl_sction_excess  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ssex_code') AS ssex_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ssex_desc') AS ssex_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ssex_scl_code') AS ssex_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ssex_sect_code') AS ssex_sect_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ssex_bind_code') AS ssex_bind_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ssex_bind_type') AS ssex_bind_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ssex_sect_sht_desc') AS ssex_sect_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ssex_depend_loss_type') AS ssex_depend_loss_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ssex_tl_excess_rate_type') AS ssex_tl_excess_rate_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ssex_tl_excess_rate') AS ssex_tl_excess_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ssex_tl_excess_min') AS ssex_tl_excess_min,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ssex_tl_excess_max') AS ssex_tl_excess_max,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ssex_tl_claim_ex_rate_type') AS ssex_tl_claim_ex_rate_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ssex_tl_claim_ex_rate') AS ssex_tl_claim_ex_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ssex_tl_claim_ex_min') AS ssex_tl_claim_ex_min,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ssex_tl_claim_ex_max') AS ssex_tl_claim_ex_max,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ssex_pl_excess_rate_type') AS ssex_pl_excess_rate_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ssex_pl_excess_rate') AS ssex_pl_excess_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ssex_pl_excess_min') AS ssex_pl_excess_min,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ssex_pl_excess_max') AS ssex_pl_excess_max,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ssex_pl_claim_ex_rate_type') AS ssex_pl_claim_ex_rate_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ssex_pl_claim_ex_rate') AS ssex_pl_claim_ex_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ssex_pl_claim_ex_min') AS ssex_pl_claim_ex_min,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ssex_pl_claim_ex_max') AS ssex_pl_claim_ex_max,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ssex_conditions') AS ssex_conditions,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ssex_computation_type') AS ssex_computation_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ssex_wef') AS ssex_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ssex_wet') AS ssex_wet,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_subcl_sction_excess'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
