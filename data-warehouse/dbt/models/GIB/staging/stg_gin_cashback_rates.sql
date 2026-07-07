-- source: GIB.tq_gis.gin_cashback_rates  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cashr_code') AS cashr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cashr_pro_code') AS cashr_pro_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cashr_level') AS cashr_level,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cashr_rate') AS cashr_rate,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_cashback_rates'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
