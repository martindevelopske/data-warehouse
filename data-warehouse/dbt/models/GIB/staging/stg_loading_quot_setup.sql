-- source: GIB.tq_gis.loading_quot_setup  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'product')  AS product,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'scl_code')  AS scl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clause_type') AS clause_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clauses')  AS clauses,
  JSONExtractString(if(op = 'd', before_data, after_data), 'value')    AS value,
  JSONExtractString(if(op = 'd', before_data, after_data), 'compulsory') AS compulsory,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clause_id') AS clause_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'load_code') AS load_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'loaded')   AS loaded,
  JSONExtractString(if(op = 'd', before_data, after_data), 'error')    AS error,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cls_code')  AS cls_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clause_created') AS clause_created,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'loading_quot_setup'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
