-- source: GIB.tq_gis.gin_ren_risk_excess  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 're_ipu_code') AS re_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 're_excess_rate') AS re_excess_rate,
  JSONExtractString(if(op = 'd', before_data, after_data), 're_excess_type') AS re_excess_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 're_excess_rate_type') AS re_excess_rate_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 're_excess_min') AS re_excess_min,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 're_excess_max') AS re_excess_max,
  JSONExtractString(if(op = 'd', before_data, after_data), 're_comments') AS re_comments,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_ren_risk_excess'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
