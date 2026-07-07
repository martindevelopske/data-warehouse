-- source: GIB.tq_gis.gin_class_trans_lvl_accounts  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctla_code') AS ctla_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ctla_trac_trnt_code') AS ctla_trac_trnt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctla_trac_scl_code') AS ctla_trac_scl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ctla_gl_acc') AS ctla_gl_acc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ctla_contra_gl_acc') AS ctla_contra_gl_acc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ctla_btr_trans_code') AS ctla_btr_trans_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ctla_trnt_type') AS ctla_trnt_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_class_trans_lvl_accounts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
