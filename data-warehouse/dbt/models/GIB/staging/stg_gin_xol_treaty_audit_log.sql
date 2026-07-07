-- source: GIB.tq_gis.gin_xol_treaty_audit_log  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xtal_code') AS xtal_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xtal_xas_code') AS xtal_xas_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xtal_status') AS xtal_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xtal_status_by') AS xtal_status_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xtal_status_date') AS xtal_status_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_xol_treaty_audit_log'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
