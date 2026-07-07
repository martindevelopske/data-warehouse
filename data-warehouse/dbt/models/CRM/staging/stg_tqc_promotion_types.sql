-- source: CRM.tq_crm.tqc_promotion_types  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prom_code') AS prom_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prom_type') AS prom_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prom_desc') AS prom_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prom_prefix') AS prom_prefix,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prom_promote') AS prom_promote,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_promotion_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
