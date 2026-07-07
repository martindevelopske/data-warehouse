-- source: GIB.tq_gis.qd_context  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'id')        AS id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'err_instance_id') AS err_instance_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'name')     AS name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'value')    AS value,
  JSONExtractString(if(op = 'd', before_data, after_data), 'created_on') AS created_on,
  JSONExtractString(if(op = 'd', before_data, after_data), 'created_by') AS created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'changed_on') AS changed_on,
  JSONExtractString(if(op = 'd', before_data, after_data), 'changed_by') AS changed_by,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'qd_context'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
