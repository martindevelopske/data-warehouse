-- source: GIB.tq_gis.perils_cleanup_table  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'peril_cleanup_code') AS peril_cleanup_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'peril_cleanup_class') AS peril_cleanup_class,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'peril_code') AS peril_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'perils_cleanup_table'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
