-- source: GIB.tq_gis.gin_services_details  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'srv_id')    AS srv_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srv_sht_desc') AS srv_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srv_desc') AS srv_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_services_details'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
