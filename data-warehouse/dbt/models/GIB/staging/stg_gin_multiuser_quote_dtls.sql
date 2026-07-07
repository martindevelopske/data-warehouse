-- source: GIB.tq_gis.gin_multiuser_quote_dtls  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mcd_code')  AS mcd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mcd_quot_code') AS mcd_quot_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mcd_usr_code') AS mcd_usr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mcd_scl_code') AS mcd_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mcd_gen_quot_code') AS mcd_gen_quot_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_multiuser_quote_dtls'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
