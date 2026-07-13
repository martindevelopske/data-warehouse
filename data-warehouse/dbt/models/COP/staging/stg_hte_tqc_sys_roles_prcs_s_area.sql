-- source: COP.tq_crm.hte_tqc_sys_roles_prcs_s_area  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')) AS rn_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRPSA_CREDIT_LIMIT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SRPSA_CREDIT_LIMIT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'srpsa_credit_limit')) AS srpsa_credit_limit,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRPSA_DEBIT_LIMIT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SRPSA_DEBIT_LIMIT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'srpsa_debit_limit')) AS srpsa_debit_limit,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRPSA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SRPSA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'srpsa_code')) AS srpsa_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRPSA_GRANT_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SRPSA_GRANT_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'srpsa_grant_date')) AS srpsa_grant_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRPSA_SPRSA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SRPSA_SPRSA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'srpsa_sprsa_code')) AS srpsa_sprsa_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRPSA_SRPRA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SRPSA_SRPRA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'srpsa_srpra_code')) AS srpsa_srpra_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'hte_tqc_sys_roles_prcs_s_area'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
