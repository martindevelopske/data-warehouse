-- source: CRM.tq_crm.tqc_evolve_user_roles  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'eur_id')    AS eur_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'eur_user_id') AS eur_user_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'eur_role_id') AS eur_role_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eur_created_by') AS eur_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eur_created_at') AS eur_created_at,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eur_updated_by') AS eur_updated_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eur_updated_at') AS eur_updated_at,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eur_expires_at') AS eur_expires_at,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_evolve_user_roles'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
