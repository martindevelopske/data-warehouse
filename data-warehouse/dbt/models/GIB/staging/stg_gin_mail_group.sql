-- source: GIB.tq_gis.gin_mail_group  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mg_code')   AS mg_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mg_usr_code') AS mg_usr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_mail_group'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
