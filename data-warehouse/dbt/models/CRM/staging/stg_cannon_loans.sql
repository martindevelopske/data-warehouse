-- source: CRM.tq_crm.cannon_loans  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'loan_no')  AS loan_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policy_no') AS policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'loanee')   AS loanee,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'cannon_loans'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
