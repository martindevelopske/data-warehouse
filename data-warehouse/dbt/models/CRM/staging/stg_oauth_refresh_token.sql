-- source: CRM.tq_crm.oauth_refresh_token  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'token_id') AS token_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'token')    AS token,
  JSONExtractString(if(op = 'd', before_data, after_data), 'authentication') AS authentication,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'oauth_refresh_token'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
