-- source: GIB.tq_gis.gin_doc_general_sections  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dgs_code')  AS dgs_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dgs_heading') AS dgs_heading,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dgs_narration') AS dgs_narration,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dgs_pro_code') AS dgs_pro_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dgs_dhd_code') AS dgs_dhd_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_doc_general_sections'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
