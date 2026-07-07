-- source: GIB.tq_gis.gin_duplicate_loaded_allocs  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtran_no')  AS mtran_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtran_settlement') AS mtran_settlement,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'drtamnt')   AS drtamnt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'diff')      AS diff,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cnr')       AS cnr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tmap_code') AS tmap_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_duplicate_loaded_allocs'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
