-- source: CRM.tq_crm.hte_tqc_sso_tokens  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'code')      AS code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'access_token') AS access_token,
  JSONExtractString(if(op = 'd', before_data, after_data), 'client_id') AS client_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'expires_in') AS expires_in,
  JSONExtractString(if(op = 'd', before_data, after_data), 'not_before_policy') AS not_before_policy,
  JSONExtractString(if(op = 'd', before_data, after_data), 'refresh_token') AS refresh_token,
  JSONExtractString(if(op = 'd', before_data, after_data), 'refresh_token_expires_in') AS refresh_token_expires_in,
  JSONExtractString(if(op = 'd', before_data, after_data), 'scope')    AS scope,
  JSONExtractString(if(op = 'd', before_data, after_data), 'session_state') AS session_state,
  JSONExtractString(if(op = 'd', before_data, after_data), 'token_type') AS token_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'username') AS username,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'hte_tqc_sso_tokens'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
