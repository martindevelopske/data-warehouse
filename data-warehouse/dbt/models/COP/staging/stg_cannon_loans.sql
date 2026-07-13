-- source: COP.tq_crm.cannon_loans  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'LOAN_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'LOAN_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'loan_no')) AS loan_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'POLICY_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'POLICY_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'policy_no')) AS policy_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LOANEE'), JSONExtractString(if(op = 'd', before_data, after_data), 'LOANEE'), JSONExtractString(if(op = 'd', before_data, after_data), 'loanee')) AS loanee,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'cannon_loans'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
