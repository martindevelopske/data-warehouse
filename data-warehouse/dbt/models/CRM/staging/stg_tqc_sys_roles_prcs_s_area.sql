-- source: CRM.tq_crm.tqc_sys_roles_prcs_s_area  topic: CRM_tq_crm_medium
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'srpsa_code') AS srpsa_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'srpsa_srpra_code') AS srpsa_srpra_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'srpsa_sprsa_code') AS srpsa_sprsa_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'srpsa_debit_limit') AS srpsa_debit_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'srpsa_credit_limit') AS srpsa_credit_limit,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srpsa_grant_date') AS srpsa_grant_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_medium
WHERE source_table = 'tqc_sys_roles_prcs_s_area'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
