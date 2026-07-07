-- source: CRM.tq_crm.hte_tqc_ticket_modules  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tm_code')   AS tm_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tm_max_authorization_amount') AS tm_max_authorization_amount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tm_version') AS tm_version,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tm_desc_description') AS tm_desc_description,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tm_short_description') AS tm_short_description,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'hte_tqc_ticket_modules'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
