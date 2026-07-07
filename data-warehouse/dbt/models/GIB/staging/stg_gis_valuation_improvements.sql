-- source: GIB.tq_gis.gis_valuation_improvements  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vimp_code') AS vimp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vimp_vdt_code') AS vimp_vdt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vimp_improvement') AS vimp_improvement,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vimp_creation_date') AS vimp_creation_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vimp_review_date') AS vimp_review_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vimp_status') AS vimp_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vimp_done_date') AS vimp_done_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gis_valuation_improvements'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
