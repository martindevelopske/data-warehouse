-- source: GIB.tq_gis.evt_operators_systems  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'oper_id')   AS oper_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'service_type') AS service_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'system_name') AS system_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'email_schedule') AS email_schedule,
  JSONExtractString(if(op = 'd', before_data, after_data), 'paging_schedule') AS paging_schedule,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'evt_operators_systems'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
