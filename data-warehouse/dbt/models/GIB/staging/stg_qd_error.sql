-- source: GIB.tq_gis.qd_error  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'id')        AS id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'error_category_id') AS error_category_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'error_category_name') AS error_category_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'application_id') AS application_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'application_name') AS application_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'code')      AS code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'name')     AS name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'description') AS description,
  JSONExtractString(if(op = 'd', before_data, after_data), 'identifier_name') AS identifier_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'default_text') AS default_text,
  JSONExtractString(if(op = 'd', before_data, after_data), 'created_on') AS created_on,
  JSONExtractString(if(op = 'd', before_data, after_data), 'created_by') AS created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'changed_on') AS changed_on,
  JSONExtractString(if(op = 'd', before_data, after_data), 'changed_by') AS changed_by,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'default_error_code') AS default_error_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'substitute_string') AS substitute_string,
  JSONExtractString(if(op = 'd', before_data, after_data), 'recommendation') AS recommendation,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'qd_error'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
