-- source: GIB.tq_gis.gin_xol_arrgm_order_ranges  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolor_code') AS xolor_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolor_xas_code') AS xolor_xas_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xolor_order_name') AS xolor_order_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolor_order_from') AS xolor_order_from,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolor_order_to') AS xolor_order_to,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_xol_arrgm_order_ranges'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
