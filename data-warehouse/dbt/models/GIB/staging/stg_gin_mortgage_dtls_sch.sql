-- source: GIB.tq_gis.gin_mortgage_dtls_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mords_code') AS mords_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mords_ipu_code') AS mords_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mords_details') AS mords_details,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_mortgage_dtls_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
