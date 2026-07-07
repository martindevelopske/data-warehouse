-- source: GIB.tq_gis.tqc_sys_roles_prcs_s_area22102019  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'srpsa_code') AS srpsa_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'srpsa_srpra_code') AS srpsa_srpra_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'srpsa_sprsa_code') AS srpsa_sprsa_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'srpsa_debit_limit') AS srpsa_debit_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'srpsa_credit_limit') AS srpsa_credit_limit,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'tqc_sys_roles_prcs_s_area22102019'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
