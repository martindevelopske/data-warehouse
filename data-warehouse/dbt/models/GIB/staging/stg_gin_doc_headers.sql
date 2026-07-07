-- source: GIB.tq_gis.gin_doc_headers  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dhd_code')  AS dhd_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dhd_heading') AS dhd_heading,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dhd_narration') AS dhd_narration,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dhd_pro_code') AS dhd_pro_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_doc_headers'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
