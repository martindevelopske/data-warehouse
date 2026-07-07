-- source: GIB.tq_gis.act_id_membership  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'user_id_') AS user_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'group_id_') AS group_id_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'act_id_membership'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
