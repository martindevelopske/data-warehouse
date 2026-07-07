-- source: GIB.tq_gis.gin_doc_sections  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dsec_code') AS dsec_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dsec_heading') AS dsec_heading,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dsec_dhd_code') AS dsec_dhd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dsec_scl_code') AS dsec_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dsec_level') AS dsec_level,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_doc_sections'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
