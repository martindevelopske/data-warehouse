-- source: GIB.tq_gis.gin_trans_lvl_accounts  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tla_code')  AS tla_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tla_trnt_code') AS tla_trnt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tla_gl_acc') AS tla_gl_acc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tla_contra_gl_acc') AS tla_contra_gl_acc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tla_btr_trans_code') AS tla_btr_trans_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tla_trnt_type') AS tla_trnt_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tla_frgn_acc_no') AS tla_frgn_acc_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tla_frgn_contra_acc_no') AS tla_frgn_contra_acc_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_trans_lvl_accounts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
