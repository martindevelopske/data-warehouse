-- source: GIB.tq_gis.gin_certificate_print  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cerp_pcq_code') AS cerp_pcq_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cerp_user') AS cerp_user,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cerp_user_code') AS cerp_user_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_certificate_print'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
