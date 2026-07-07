-- source: CRM.tq_crm.agents_brian  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'agn_name') AS agn_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'agents_brian'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
