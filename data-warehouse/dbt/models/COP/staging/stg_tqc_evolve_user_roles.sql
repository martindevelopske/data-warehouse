-- source: COP.tq_crm.tqc_evolve_user_roles  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'EUR_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'EUR_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'eur_id')) AS eur_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EUR_USER_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'EUR_USER_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'eur_user_id')) AS eur_user_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EUR_ROLE_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'EUR_ROLE_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'eur_role_id')) AS eur_role_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EUR_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'EUR_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'eur_created_by')) AS eur_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EUR_CREATED_AT'), JSONExtractString(if(op = 'd', before_data, after_data), 'EUR_CREATED_AT'), JSONExtractString(if(op = 'd', before_data, after_data), 'eur_created_at')) AS eur_created_at,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EUR_UPDATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'EUR_UPDATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'eur_updated_by')) AS eur_updated_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EUR_UPDATED_AT'), JSONExtractString(if(op = 'd', before_data, after_data), 'EUR_UPDATED_AT'), JSONExtractString(if(op = 'd', before_data, after_data), 'eur_updated_at')) AS eur_updated_at,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EUR_EXPIRES_AT'), JSONExtractString(if(op = 'd', before_data, after_data), 'EUR_EXPIRES_AT'), JSONExtractString(if(op = 'd', before_data, after_data), 'eur_expires_at')) AS eur_expires_at,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_evolve_user_roles'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
