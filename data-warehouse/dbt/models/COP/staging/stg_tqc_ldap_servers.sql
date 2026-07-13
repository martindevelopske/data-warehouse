-- source: COP.tq_crm.tqc_ldap_servers  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'LDAPS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'LDAPS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ldaps_code')) AS ldaps_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LDAPS_SERVER'), JSONExtractString(if(op = 'd', before_data, after_data), 'LDAPS_SERVER'), JSONExtractString(if(op = 'd', before_data, after_data), 'ldaps_server')) AS ldaps_server,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LDAPS_DOMAIN'), JSONExtractString(if(op = 'd', before_data, after_data), 'LDAPS_DOMAIN'), JSONExtractString(if(op = 'd', before_data, after_data), 'ldaps_domain')) AS ldaps_domain,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LDAPS_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'LDAPS_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ldaps_org_code')) AS ldaps_org_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_ldap_servers'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
