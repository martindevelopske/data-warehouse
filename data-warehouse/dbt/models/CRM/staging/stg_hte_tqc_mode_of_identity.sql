-- source: CRM.tq_crm.hte_tqc_mode_of_identity  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'moi_code')  AS moi_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'moi_created_date') AS moi_created_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'moi_modified_date') AS moi_modified_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'moi_org_code') AS moi_org_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'moi_created_by') AS moi_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'moi_format') AS moi_format,
  JSONExtractString(if(op = 'd', before_data, after_data), 'moi_format_error') AS moi_format_error,
  JSONExtractString(if(op = 'd', before_data, after_data), 'moi_modified_by') AS moi_modified_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'moi_name') AS moi_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'hte_tqc_mode_of_identity'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
