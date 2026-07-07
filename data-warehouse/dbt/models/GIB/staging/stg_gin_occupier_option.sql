-- source: GIB.tq_gis.gin_occupier_option  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'oco_code')  AS oco_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'oco_ipu_code') AS oco_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'oco_qr_code') AS oco_qr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'oco_desc') AS oco_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'oco_limit') AS oco_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'oco_item_no') AS oco_item_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_occupier_option'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
