-- source: GIB.tq_gis.pas_edoc_meta  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'pemet_code') AS pemet_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pemet_rnum') AS pemet_rnum,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pemet_type') AS pemet_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pemet_madatory') AS pemet_madatory,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pemet_name') AS pemet_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pemet_purpose') AS pemet_purpose,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'pas_edoc_meta'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
