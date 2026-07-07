-- source: GIB.tq_gis.gin_sect_prl_excess_rates  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sper_code') AS sper_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sper_sspr_code') AS sper_sspr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sper_sect_code') AS sper_sect_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sper_scl_ode') AS sper_scl_ode,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sper_rng_from') AS sper_rng_from,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sper_rng_to') AS sper_rng_to,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sper_pl_type') AS sper_pl_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sper_pl_amt') AS sper_pl_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sper_pl_max_type') AS sper_pl_max_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sper_pl_max_amt') AS sper_pl_max_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sper_tl_type') AS sper_tl_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sper_tl_amt') AS sper_tl_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sper_tl_max_type') AS sper_tl_max_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sper_tl_max_amt') AS sper_tl_max_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sper_loss_type') AS sper_loss_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sper_excess_type') AS sper_excess_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sper_excess') AS sper_excess,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sper_excess_min') AS sper_excess_min,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sper_excess_max') AS sper_excess_max,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_sect_prl_excess_rates'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
