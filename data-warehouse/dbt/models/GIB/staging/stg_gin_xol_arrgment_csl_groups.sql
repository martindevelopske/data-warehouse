-- source: GIB.tq_gis.gin_xol_arrgment_csl_groups  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolcg_code') AS xolcg_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolcg_xas_code') AS xolcg_xas_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xolcg_group_name') AS xolcg_group_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolcg_csl_from') AS xolcg_csl_from,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolcg_csl_to') AS xolcg_csl_to,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_xol_arrgment_csl_groups'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
