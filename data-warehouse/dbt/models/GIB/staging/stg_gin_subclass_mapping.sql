-- source: GIB.tq_gis.gin_subclass_mapping  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'scm_code')  AS scm_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'scm_scl_code') AS scm_scl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'scm_mapped_code') AS scm_mapped_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_subclass_mapping'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
