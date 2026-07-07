-- source: GIB.tq_gis.smp_credentials$  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'owner')    AS owner,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'service_type') AS service_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'service_name') AS service_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'username') AS username,
  JSONExtractString(if(op = 'd', before_data, after_data), 'password') AS password,
  JSONExtractString(if(op = 'd', before_data, after_data), 'role')     AS role,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'smp_credentials$'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
