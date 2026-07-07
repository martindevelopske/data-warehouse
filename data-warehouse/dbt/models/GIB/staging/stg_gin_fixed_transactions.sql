-- source: GIB.tq_gis.gin_fixed_transactions  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'ft_trnt_code') AS ft_trnt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ft_scl_code') AS ft_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ft_order')  AS ft_order,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_fixed_transactions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
