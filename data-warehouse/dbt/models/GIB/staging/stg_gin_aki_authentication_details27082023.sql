-- source: GIB.tq_gis.gin_aki_authentication_details27082023  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'aad_code')  AS aad_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aad_authorization') AS aad_authorization,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aad_sub_key') AS aad_sub_key,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aad_user_id') AS aad_user_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'issued_at') AS issued_at,
  JSONExtractString(if(op = 'd', before_data, after_data), 'expires_at') AS expires_at,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_aki_authentication_details27082023'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
