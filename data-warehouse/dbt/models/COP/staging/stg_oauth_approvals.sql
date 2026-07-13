-- source: COP.tq_crm.oauth_approvals  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'USERID'), JSONExtractString(if(op = 'd', before_data, after_data), 'USERID'), JSONExtractString(if(op = 'd', before_data, after_data), 'userid')) AS userid,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLIENTID'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLIENTID'), JSONExtractString(if(op = 'd', before_data, after_data), 'clientid')) AS clientid,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SCOPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SCOPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'scope')) AS scope,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'status')) AS status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EXPIRESAT'), JSONExtractString(if(op = 'd', before_data, after_data), 'EXPIRESAT'), JSONExtractString(if(op = 'd', before_data, after_data), 'expiresat')) AS expiresat,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LASTMODIFIEDAT'), JSONExtractString(if(op = 'd', before_data, after_data), 'LASTMODIFIEDAT'), JSONExtractString(if(op = 'd', before_data, after_data), 'lastmodifiedat')) AS lastmodifiedat,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'oauth_approvals'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
