-- source: GIB.tq_gis.evt_profile  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'profile_id') AS profile_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'profile_name') AS profile_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'profile_description') AS profile_description,
  JSONExtractString(if(op = 'd', before_data, after_data), 'service_name') AS service_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'evt_profile'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
