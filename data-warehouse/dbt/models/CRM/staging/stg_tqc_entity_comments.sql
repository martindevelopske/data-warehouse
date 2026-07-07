-- source: CRM.tq_crm.tqc_entity_comments  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ecmt_code') AS ecmt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ecmt_comment') AS ecmt_comment,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ecmt_disposition') AS ecmt_disposition,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ecmt_user_code') AS ecmt_user_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ecmt_account_code') AS ecmt_account_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ecmt_created_by') AS ecmt_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ecmt_created_date') AS ecmt_created_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ecmt_modified_by') AS ecmt_modified_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ecmt_modified_date') AS ecmt_modified_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_entity_comments'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
