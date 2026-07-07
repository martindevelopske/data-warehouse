-- source: GIB.tq_gis.gin_class_of_business_budget  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cobb_code') AS cobb_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cobb_percentage') AS cobb_percentage,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cobb_amount') AS cobb_amount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cobb_cla_code') AS cobb_cla_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cobb_gby_code') AS cobb_gby_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_class_of_business_budget'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
