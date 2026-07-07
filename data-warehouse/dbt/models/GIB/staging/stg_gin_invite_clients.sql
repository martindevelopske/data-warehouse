-- source: GIB.tq_gis.gin_invite_clients  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'invite_cl_id') AS invite_cl_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'invite_cl_name') AS invite_cl_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'invite_cl_email') AS invite_cl_email,
  JSONExtractString(if(op = 'd', before_data, after_data), 'invite_date_created') AS invite_date_created,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_invite_clients'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
