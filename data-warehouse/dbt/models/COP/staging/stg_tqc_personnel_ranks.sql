-- source: COP.tq_crm.tqc_personnel_ranks  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'PR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'PR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'pr_code')) AS pr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PR_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'PR_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'pr_desc')) AS pr_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_personnel_ranks'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
