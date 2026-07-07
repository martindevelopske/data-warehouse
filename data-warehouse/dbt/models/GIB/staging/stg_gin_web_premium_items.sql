-- source: GIB.tq_gis.gin_web_premium_items  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gwpi_code') AS gwpi_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gwpi_scl_code') AS gwpi_scl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gwpi_name') AS gwpi_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_premium_items'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
