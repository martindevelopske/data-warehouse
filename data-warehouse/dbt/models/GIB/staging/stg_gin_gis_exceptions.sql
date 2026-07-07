-- source: GIB.tq_gis.gin_gis_exceptions  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'gge_code') AS gge_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gge_exception') AS gge_exception,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gge_check_exception') AS gge_check_exception,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gge_appl_module') AS gge_appl_module,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gge_exception_by') AS gge_exception_by,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_gis_exceptions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
