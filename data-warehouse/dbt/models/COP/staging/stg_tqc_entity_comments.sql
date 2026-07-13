-- source: COP.tq_crm.tqc_entity_comments  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'ECMT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ECMT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ecmt_code')) AS ecmt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ECMT_COMMENT'), JSONExtractString(if(op = 'd', before_data, after_data), 'ECMT_COMMENT'), JSONExtractString(if(op = 'd', before_data, after_data), 'ecmt_comment')) AS ecmt_comment,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ECMT_DISPOSITION'), JSONExtractString(if(op = 'd', before_data, after_data), 'ECMT_DISPOSITION'), JSONExtractString(if(op = 'd', before_data, after_data), 'ecmt_disposition')) AS ecmt_disposition,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ECMT_USER_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ECMT_USER_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ecmt_user_code')) AS ecmt_user_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ECMT_ACCOUNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ECMT_ACCOUNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ecmt_account_code')) AS ecmt_account_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ECMT_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'ECMT_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'ecmt_created_by')) AS ecmt_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ECMT_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ECMT_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ecmt_created_date')) AS ecmt_created_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ECMT_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'ECMT_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'ecmt_modified_by')) AS ecmt_modified_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ECMT_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ECMT_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ecmt_modified_date')) AS ecmt_modified_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_entity_comments'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
