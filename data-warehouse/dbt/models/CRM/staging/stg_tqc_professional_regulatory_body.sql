-- source: CRM.tq_crm.tqc_professional_regulatory_body  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prb_code')  AS prb_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prb_name') AS prb_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prb_description') AS prb_description,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_professional_regulatory_body'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
