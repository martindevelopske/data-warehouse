-- source: GIB.tq_gis.kra_make_and_model  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'make')     AS make,
  JSONExtractString(if(op = 'd', before_data, after_data), 'model')    AS model,
  JSONExtractString(if(op = 'd', before_data, after_data), 'body_type') AS body_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'make_loaded') AS make_loaded,
  JSONExtractString(if(op = 'd', before_data, after_data), 'model_loaded') AS model_loaded,
  JSONExtractString(if(op = 'd', before_data, after_data), 'body_loaded') AS body_loaded,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'make_seq')  AS make_seq,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'model_seq') AS model_seq,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'body_seq')  AS body_seq,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'kra_make_and_model'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
