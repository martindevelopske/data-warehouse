-- source: GIB.tq_gis.gin_gl_trans_test  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'gltran_trnt_code') AS gltran_trnt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gltran_gltran_acc') AS gltran_gltran_acc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gltran_contra_acc') AS gltran_contra_acc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gltran_u_c_trans') AS gltran_u_c_trans,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gltran_scl_code') AS gltran_scl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gltran_btr_trans_code') AS gltran_btr_trans_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gltran_level') AS gltran_level,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gltran_type') AS gltran_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trnt_appl_trans_type_lvl') AS trnt_appl_trans_type_lvl,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trnt_local_foreign_split') AS trnt_local_foreign_split,
  JSONExtractString(if(op = 'd', before_data, after_data), 'frgn_or_local') AS frgn_or_local,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gltran_gltran_f_acc') AS gltran_gltran_f_acc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gltran_contra_f_acc') AS gltran_contra_f_acc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_gl_trans_test'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
