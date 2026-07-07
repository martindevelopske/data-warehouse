-- source: GIB.tq_gis.gin_electronic_err_tab  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'geet_code') AS geet_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'geet_err') AS geet_err,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_electronic_err_tab'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
