-- source: CRM.tq_crm.oauth_access_token  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'token_id') AS token_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'token')    AS token,
  JSONExtractString(if(op = 'd', before_data, after_data), 'authentication_id') AS authentication_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'user_name') AS user_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'client_id') AS client_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'authentication') AS authentication,
  JSONExtractString(if(op = 'd', before_data, after_data), 'refresh_token') AS refresh_token,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'oauth_access_token'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
