-- source: GIB.tq_gis.user_constraintsbkp  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'owner')    AS owner,
  JSONExtractString(if(op = 'd', before_data, after_data), 'constraint_name') AS constraint_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'constraint_type') AS constraint_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'table_name') AS table_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'r_owner')  AS r_owner,
  JSONExtractString(if(op = 'd', before_data, after_data), 'r_constraint_name') AS r_constraint_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'delete_rule') AS delete_rule,
  JSONExtractString(if(op = 'd', before_data, after_data), 'status')   AS status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'deferrable') AS deferrable,
  JSONExtractString(if(op = 'd', before_data, after_data), 'deferred') AS deferred,
  JSONExtractString(if(op = 'd', before_data, after_data), 'validated') AS validated,
  JSONExtractString(if(op = 'd', before_data, after_data), 'generated') AS generated,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bad')      AS bad,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rely')     AS rely,
  JSONExtractString(if(op = 'd', before_data, after_data), 'last_change') AS last_change,
  JSONExtractString(if(op = 'd', before_data, after_data), 'index_owner') AS index_owner,
  JSONExtractString(if(op = 'd', before_data, after_data), 'index_name') AS index_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'invalid')  AS invalid,
  JSONExtractString(if(op = 'd', before_data, after_data), 'view_related') AS view_related,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'user_constraintsbkp'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
