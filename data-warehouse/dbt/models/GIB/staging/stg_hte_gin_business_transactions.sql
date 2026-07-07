-- source: GIB.tq_gis.hte_gin_business_transactions  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'btr_clm_uw') AS btr_clm_uw,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'btr_credit_code') AS btr_credit_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'btr_debit_code') AS btr_debit_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'btr_trans_type') AS btr_trans_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'btr_credit_code_aliase') AS btr_credit_code_aliase,
  JSONExtractString(if(op = 'd', before_data, after_data), 'btr_debit_code_aliase') AS btr_debit_code_aliase,
  JSONExtractString(if(op = 'd', before_data, after_data), 'btr_endos_prefix') AS btr_endos_prefix,
  JSONExtractString(if(op = 'd', before_data, after_data), 'btr_trans_code') AS btr_trans_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'hte_gin_business_transactions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
