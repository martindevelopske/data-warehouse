-- source: CRM.tq_crm.tqc_inci_action_types  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'icty_code') AS icty_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'icty_sht_desc') AS icty_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'icty_desc') AS icty_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'icty_date') AS icty_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_inci_action_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
