-- source: COP.tq_crm.oauth_access_token  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'TOKEN_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'TOKEN_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'token_id')) AS token_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TOKEN'), JSONExtractString(if(op = 'd', before_data, after_data), 'TOKEN'), JSONExtractString(if(op = 'd', before_data, after_data), 'token')) AS token,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AUTHENTICATION_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'AUTHENTICATION_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'authentication_id')) AS authentication_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USER_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'USER_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'user_name')) AS user_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLIENT_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLIENT_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'client_id')) AS client_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AUTHENTICATION'), JSONExtractString(if(op = 'd', before_data, after_data), 'AUTHENTICATION'), JSONExtractString(if(op = 'd', before_data, after_data), 'authentication')) AS authentication,
  if(JSONHas(if(op = 'd', before_data, after_data), 'REFRESH_TOKEN'), JSONExtractString(if(op = 'd', before_data, after_data), 'REFRESH_TOKEN'), JSONExtractString(if(op = 'd', before_data, after_data), 'refresh_token')) AS refresh_token,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'oauth_access_token'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
