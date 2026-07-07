-- source: CRM.tq_crm.tqc_lead_dispositions  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ldd_code')  AS ldd_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ldd_name') AS ldd_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ldd_description') AS ldd_description,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_lead_dispositions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
