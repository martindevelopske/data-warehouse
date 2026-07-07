-- source: CRM.tq_crm.tqc_ldap_servers  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ldaps_code') AS ldaps_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ldaps_server') AS ldaps_server,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ldaps_domain') AS ldaps_domain,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ldaps_org_code') AS ldaps_org_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_ldap_servers'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
