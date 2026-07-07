-- source: CRM.tq_crm.tqc_camp_activities  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cma_code')  AS cma_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cma_cmp_code') AS cma_cmp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cma_act_code') AS cma_act_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_camp_activities'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
