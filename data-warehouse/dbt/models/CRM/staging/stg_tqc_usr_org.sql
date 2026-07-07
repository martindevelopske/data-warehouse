-- source: CRM.tq_crm.tqc_usr_org  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'uorg_code') AS uorg_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'uorg_org_code') AS uorg_org_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'uorg_usr_code') AS uorg_usr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'uorg_wef') AS uorg_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'uorg_wet') AS uorg_wet,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_usr_org'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
