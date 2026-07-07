-- source: GIB.tq_gis.gin_xol_treaty_arrangements  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xta_code')  AS xta_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xta_sht_desc') AS xta_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xta_desc') AS xta_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xta_type') AS xta_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xta_vlmp') AS xta_vlmp,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_xol_treaty_arrangements'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
