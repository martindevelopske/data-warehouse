-- source: COP.tq_crm.oauth_refresh_token  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'TOKEN_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'TOKEN_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'token_id')) AS token_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TOKEN'), JSONExtractString(if(op = 'd', before_data, after_data), 'TOKEN'), JSONExtractString(if(op = 'd', before_data, after_data), 'token')) AS token,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AUTHENTICATION'), JSONExtractString(if(op = 'd', before_data, after_data), 'AUTHENTICATION'), JSONExtractString(if(op = 'd', before_data, after_data), 'authentication')) AS authentication,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'oauth_refresh_token'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
