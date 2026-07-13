-- source: COP.tq_crm.tqc_agent_hierarchy_criteria  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'HCR_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'HCR_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'hcr_sht_desc')) AS hcr_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'HCR_DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'HCR_DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'hcr_description')) AS hcr_description,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_agent_hierarchy_criteria'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
