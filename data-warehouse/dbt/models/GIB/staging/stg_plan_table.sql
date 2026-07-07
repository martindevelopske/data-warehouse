-- source: GIB.tq_gis.plan_table  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'statement_id') AS statement_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'timestamp') AS timestamp,
  JSONExtractString(if(op = 'd', before_data, after_data), 'remarks')  AS remarks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'operation') AS operation,
  JSONExtractString(if(op = 'd', before_data, after_data), 'options')  AS options,
  JSONExtractString(if(op = 'd', before_data, after_data), 'object_node') AS object_node,
  JSONExtractString(if(op = 'd', before_data, after_data), 'object_owner') AS object_owner,
  JSONExtractString(if(op = 'd', before_data, after_data), 'object_name') AS object_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'object_instance') AS object_instance,
  JSONExtractString(if(op = 'd', before_data, after_data), 'object_type') AS object_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'optimizer') AS optimizer,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'search_columns') AS search_columns,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'id')        AS id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'parent_id') AS parent_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'position')  AS position,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cost')      AS cost,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cardinality') AS cardinality,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bytes')     AS bytes,
  JSONExtractString(if(op = 'd', before_data, after_data), 'other_tag') AS other_tag,
  JSONExtractString(if(op = 'd', before_data, after_data), 'partition_start') AS partition_start,
  JSONExtractString(if(op = 'd', before_data, after_data), 'partition_stop') AS partition_stop,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'partition_id') AS partition_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'other')    AS other,
  JSONExtractString(if(op = 'd', before_data, after_data), 'distribution') AS distribution,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'plan_table'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
