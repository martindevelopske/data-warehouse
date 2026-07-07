-- source: CRM.tq_crm.tqc_escalation_levels  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tqel_id')   AS tqel_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tqel_tqes_id') AS tqel_tqes_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tqel_type') AS tqel_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tqel_level_id') AS tqel_level_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tqel_user_code') AS tqel_user_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_escalation_levels'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
