-- source: COP.tq_crm.hte_tqc_sso_tokens  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'code')) AS code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')) AS rn_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACCESS_TOKEN'), JSONExtractString(if(op = 'd', before_data, after_data), 'ACCESS_TOKEN'), JSONExtractString(if(op = 'd', before_data, after_data), 'access_token')) AS access_token,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLIENT_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLIENT_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'client_id')) AS client_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EXPIRES_IN'), JSONExtractString(if(op = 'd', before_data, after_data), 'EXPIRES_IN'), JSONExtractString(if(op = 'd', before_data, after_data), 'expires_in')) AS expires_in,
  if(JSONHas(if(op = 'd', before_data, after_data), 'NOT_BEFORE_POLICY'), JSONExtractString(if(op = 'd', before_data, after_data), 'NOT_BEFORE_POLICY'), JSONExtractString(if(op = 'd', before_data, after_data), 'not_before_policy')) AS not_before_policy,
  if(JSONHas(if(op = 'd', before_data, after_data), 'REFRESH_TOKEN'), JSONExtractString(if(op = 'd', before_data, after_data), 'REFRESH_TOKEN'), JSONExtractString(if(op = 'd', before_data, after_data), 'refresh_token')) AS refresh_token,
  if(JSONHas(if(op = 'd', before_data, after_data), 'REFRESH_TOKEN_EXPIRES_IN'), JSONExtractString(if(op = 'd', before_data, after_data), 'REFRESH_TOKEN_EXPIRES_IN'), JSONExtractString(if(op = 'd', before_data, after_data), 'refresh_token_expires_in')) AS refresh_token_expires_in,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SCOPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SCOPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'scope')) AS scope,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SESSION_STATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SESSION_STATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'session_state')) AS session_state,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TOKEN_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TOKEN_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'token_type')) AS token_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USERNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'USERNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'username')) AS username,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'hte_tqc_sso_tokens'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
