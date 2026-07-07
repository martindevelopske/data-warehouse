-- source: GIB.tq_gis.hte_gin_class_excess  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cex_cla_code') AS cex_cla_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cex_code')  AS cex_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cex_pl_claim_ex_max') AS cex_pl_claim_ex_max,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cex_pl_claim_ex_min') AS cex_pl_claim_ex_min,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cex_pl_claim_ex_rate') AS cex_pl_claim_ex_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cex_pl_excess_max') AS cex_pl_excess_max,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cex_pl_excess_min') AS cex_pl_excess_min,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cex_pl_excess_rate') AS cex_pl_excess_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cex_tl_claim_ex_max') AS cex_tl_claim_ex_max,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cex_tl_claim_ex_min') AS cex_tl_claim_ex_min,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cex_tl_claim_ex_rate') AS cex_tl_claim_ex_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cex_tl_excess_max') AS cex_tl_excess_max,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cex_tl_excess_min') AS cex_tl_excess_min,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cex_tl_excess_rate') AS cex_tl_excess_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cex_version') AS cex_version,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cex_wef')  AS cex_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cex_wet')  AS cex_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cex_computation_type') AS cex_computation_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cex_conditions') AS cex_conditions,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cex_depend_loss_type') AS cex_depend_loss_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cex_desc') AS cex_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cex_pl_claim_ex_rate_type') AS cex_pl_claim_ex_rate_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cex_pl_excess_rate_type') AS cex_pl_excess_rate_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cex_tl_claim_ex_rate_type') AS cex_tl_claim_ex_rate_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cex_tl_excess_rate_type') AS cex_tl_excess_rate_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'hte_gin_class_excess'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
