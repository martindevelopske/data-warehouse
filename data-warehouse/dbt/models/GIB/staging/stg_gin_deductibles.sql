-- source: GIB.tq_gis.gin_deductibles  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ded_item_no') AS ded_item_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ded_deductible') AS ded_deductible,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ded_ipu_code') AS ded_ipu_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_deductibles'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
