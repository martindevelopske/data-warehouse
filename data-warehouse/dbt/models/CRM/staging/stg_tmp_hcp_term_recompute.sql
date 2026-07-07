-- source: CRM.tq_crm.tmp_hcp_term_recompute  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pol_code')  AS pol_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'endr_code') AS endr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pol_term')  AS pol_term,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pol_extended_term') AS pol_extended_term,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'endr_extended_term') AS endr_extended_term,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'endr_term') AS endr_term,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'new_term')  AS new_term,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_maturity_date') AS pol_maturity_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'endr_cover_to_date') AS endr_cover_to_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'endr_maturity_date') AS endr_maturity_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'new_maturity_date') AS new_maturity_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tmp_hcp_term_recompute'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
