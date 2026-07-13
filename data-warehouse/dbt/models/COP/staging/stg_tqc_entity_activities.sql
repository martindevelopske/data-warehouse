-- source: COP.tq_crm.tqc_entity_activities  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'EACT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'EACT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'eact_code')) AS eact_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EACT_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'EACT_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'eact_type')) AS eact_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EACT_SUBJECT'), JSONExtractString(if(op = 'd', before_data, after_data), 'EACT_SUBJECT'), JSONExtractString(if(op = 'd', before_data, after_data), 'eact_subject')) AS eact_subject,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EACT_OWNER_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'EACT_OWNER_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'eact_owner_code')) AS eact_owner_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EACT_DUE_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'EACT_DUE_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'eact_due_date')) AS eact_due_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EACT_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'EACT_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'eact_status')) AS eact_status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EACT_BODY'), JSONExtractString(if(op = 'd', before_data, after_data), 'EACT_BODY'), JSONExtractString(if(op = 'd', before_data, after_data), 'eact_body')) AS eact_body,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EACT_ACCOUNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'EACT_ACCOUNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'eact_account_code')) AS eact_account_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EACT_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'EACT_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'eact_created_by')) AS eact_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EACT_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'EACT_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'eact_created_date')) AS eact_created_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EACT_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'EACT_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'eact_modified_by')) AS eact_modified_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EACT_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'EACT_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'eact_modified_date')) AS eact_modified_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_entity_activities'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
