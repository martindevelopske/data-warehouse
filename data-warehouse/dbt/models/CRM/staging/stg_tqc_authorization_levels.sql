-- source: CRM.tq_crm.tqc_authorization_levels  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tqal_code') AS tqal_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tqal_sprsa_code') AS tqal_sprsa_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tqal_level_id') AS tqal_level_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tqal_srls_code') AS tqal_srls_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_authorization_levels'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
