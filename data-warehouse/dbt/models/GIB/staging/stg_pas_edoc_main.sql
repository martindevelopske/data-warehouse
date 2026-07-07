-- source: GIB.tq_gis.pas_edoc_main  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'pem_name') AS pem_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pem_par_type') AS pem_par_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pem_funcnal') AS pem_funcnal,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pem_code')  AS pem_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pem_num')   AS pem_num,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pem_pemet_code') AS pem_pemet_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'pas_edoc_main'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
