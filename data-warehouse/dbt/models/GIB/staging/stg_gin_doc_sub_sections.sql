-- source: GIB.tq_gis.gin_doc_sub_sections  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dssec_code') AS dssec_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dssec_heading') AS dssec_heading,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dssec_dsec_code') AS dssec_dsec_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dssec_scl_code') AS dssec_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dssec_level') AS dssec_level,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_doc_sub_sections'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
