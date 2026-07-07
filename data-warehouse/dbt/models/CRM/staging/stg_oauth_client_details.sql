-- source: CRM.tq_crm.oauth_client_details  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'client_id') AS client_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'resource_ids') AS resource_ids,
  JSONExtractString(if(op = 'd', before_data, after_data), 'client_secret') AS client_secret,
  JSONExtractString(if(op = 'd', before_data, after_data), 'scope')    AS scope,
  JSONExtractString(if(op = 'd', before_data, after_data), 'authorized_grant_types') AS authorized_grant_types,
  JSONExtractString(if(op = 'd', before_data, after_data), 'web_server_redirect_uri') AS web_server_redirect_uri,
  JSONExtractString(if(op = 'd', before_data, after_data), 'authorities') AS authorities,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'access_token_validity') AS access_token_validity,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'refresh_token_validity') AS refresh_token_validity,
  JSONExtractString(if(op = 'd', before_data, after_data), 'additional_information') AS additional_information,
  JSONExtractString(if(op = 'd', before_data, after_data), 'autoapprove') AS autoapprove,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'oauth_client_details'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
