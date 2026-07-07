-- source: CRM.tq_crm.tqc_entity_activities  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'eact_code') AS eact_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eact_type') AS eact_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eact_subject') AS eact_subject,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'eact_owner_code') AS eact_owner_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eact_due_date') AS eact_due_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eact_status') AS eact_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eact_body') AS eact_body,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'eact_account_code') AS eact_account_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eact_created_by') AS eact_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eact_created_date') AS eact_created_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eact_modified_by') AS eact_modified_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eact_modified_date') AS eact_modified_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_entity_activities'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
