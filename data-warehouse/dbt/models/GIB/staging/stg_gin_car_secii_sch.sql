-- source: GIB.tq_gis.gin_car_secii_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'csii_ipu_code') AS csii_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'csii_item') AS csii_item,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'csii_limits_indemnity') AS csii_limits_indemnity,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'csii_deductions') AS csii_deductions,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_car_secii_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
