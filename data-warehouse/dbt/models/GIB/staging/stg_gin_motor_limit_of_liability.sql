-- source: GIB.tq_gis.gin_motor_limit_of_liability  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mll_code')  AS mll_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mll_ipu_code') AS mll_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mll_limit_desc') AS mll_limit_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mll_limit') AS mll_limit,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_motor_limit_of_liability'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
