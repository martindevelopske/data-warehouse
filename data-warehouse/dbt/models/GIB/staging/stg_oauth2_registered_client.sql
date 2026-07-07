-- source: GIB.tq_gis.oauth2_registered_client  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'id')       AS id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'client_id') AS client_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'client_id_issued_at') AS client_id_issued_at,
  JSONExtractString(if(op = 'd', before_data, after_data), 'client_secret') AS client_secret,
  JSONExtractString(if(op = 'd', before_data, after_data), 'client_secret_expires_at') AS client_secret_expires_at,
  JSONExtractString(if(op = 'd', before_data, after_data), 'client_name') AS client_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'client_authentication_methods') AS client_authentication_methods,
  JSONExtractString(if(op = 'd', before_data, after_data), 'authorization_grant_types') AS authorization_grant_types,
  JSONExtractString(if(op = 'd', before_data, after_data), 'redirect_uris') AS redirect_uris,
  JSONExtractString(if(op = 'd', before_data, after_data), 'scopes')   AS scopes,
  JSONExtractString(if(op = 'd', before_data, after_data), 'post_logout_redirect_uris') AS post_logout_redirect_uris,
  JSONExtractString(if(op = 'd', before_data, after_data), 'client_settings') AS client_settings,
  JSONExtractString(if(op = 'd', before_data, after_data), 'token_settings') AS token_settings,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'oauth2_registered_client'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
