-- source: GIB.tq_gis.oauth2_authorization_consent  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'registered_client_id') AS registered_client_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'principal_name') AS principal_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'authorities') AS authorities,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'oauth2_authorization_consent'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
