-- source: COP.tq_crm.oauth_client_details  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLIENT_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLIENT_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'client_id')) AS client_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RESOURCE_IDS'), JSONExtractString(if(op = 'd', before_data, after_data), 'RESOURCE_IDS'), JSONExtractString(if(op = 'd', before_data, after_data), 'resource_ids')) AS resource_ids,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLIENT_SECRET'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLIENT_SECRET'), JSONExtractString(if(op = 'd', before_data, after_data), 'client_secret')) AS client_secret,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SCOPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SCOPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'scope')) AS scope,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AUTHORIZED_GRANT_TYPES'), JSONExtractString(if(op = 'd', before_data, after_data), 'AUTHORIZED_GRANT_TYPES'), JSONExtractString(if(op = 'd', before_data, after_data), 'authorized_grant_types')) AS authorized_grant_types,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WEB_SERVER_REDIRECT_URI'), JSONExtractString(if(op = 'd', before_data, after_data), 'WEB_SERVER_REDIRECT_URI'), JSONExtractString(if(op = 'd', before_data, after_data), 'web_server_redirect_uri')) AS web_server_redirect_uri,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AUTHORITIES'), JSONExtractString(if(op = 'd', before_data, after_data), 'AUTHORITIES'), JSONExtractString(if(op = 'd', before_data, after_data), 'authorities')) AS authorities,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACCESS_TOKEN_VALIDITY'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ACCESS_TOKEN_VALIDITY'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'access_token_validity')) AS access_token_validity,
  if(JSONHas(if(op = 'd', before_data, after_data), 'REFRESH_TOKEN_VALIDITY'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'REFRESH_TOKEN_VALIDITY'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'refresh_token_validity')) AS refresh_token_validity,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ADDITIONAL_INFORMATION'), JSONExtractString(if(op = 'd', before_data, after_data), 'ADDITIONAL_INFORMATION'), JSONExtractString(if(op = 'd', before_data, after_data), 'additional_information')) AS additional_information,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AUTOAPPROVE'), JSONExtractString(if(op = 'd', before_data, after_data), 'AUTOAPPROVE'), JSONExtractString(if(op = 'd', before_data, after_data), 'autoapprove')) AS autoapprove,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'oauth_client_details'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
