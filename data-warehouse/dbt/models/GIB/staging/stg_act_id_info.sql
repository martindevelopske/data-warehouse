-- source: GIB.tq_gis.act_id_info  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'id_')      AS id_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rev_')      AS rev_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'user_id_') AS user_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'type_')    AS type_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'key_')     AS key_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'value_')   AS value_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'password_') AS password_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'parent_id_') AS parent_id_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'act_id_info'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
