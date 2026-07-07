-- source: CRM.tq_crm.hte_tqc_system_routines  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsr_code')  AS tsr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsr_sys_code') AS tsr_sys_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsr_descriptions') AS tsr_descriptions,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsr_function') AS tsr_function,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsr_sht_desc') AS tsr_sht_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'hte_tqc_system_routines'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
