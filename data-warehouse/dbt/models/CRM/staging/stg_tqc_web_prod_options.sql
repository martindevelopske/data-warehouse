-- source: CRM.tq_crm.tqc_web_prod_options  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'twpo_code') AS twpo_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'twpo_pop_code') AS twpo_pop_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'twpo_desc') AS twpo_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'twpo_bind_code') AS twpo_bind_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'twpo_twp_code') AS twpo_twp_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_web_prod_options'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
