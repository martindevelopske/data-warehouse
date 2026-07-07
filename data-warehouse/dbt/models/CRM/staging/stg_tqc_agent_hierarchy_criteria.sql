-- source: CRM.tq_crm.tqc_agent_hierarchy_criteria  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'hcr_sht_desc') AS hcr_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'hcr_description') AS hcr_description,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_agent_hierarchy_criteria'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
