-- source: GIB.tq_gis.smp_service_group_item_  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'owner')    AS owner,
  JSONExtractString(if(op = 'd', before_data, after_data), 'group_name') AS group_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'object_name') AS object_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'object_type') AS object_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'isagroup') AS isagroup,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'smp_service_group_item_'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
