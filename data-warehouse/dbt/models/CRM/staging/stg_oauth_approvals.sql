-- source: CRM.tq_crm.oauth_approvals  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'userid')   AS userid,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clientid') AS clientid,
  JSONExtractString(if(op = 'd', before_data, after_data), 'scope')    AS scope,
  JSONExtractString(if(op = 'd', before_data, after_data), 'status')   AS status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'expiresat') AS expiresat,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lastmodifiedat') AS lastmodifiedat,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'oauth_approvals'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
