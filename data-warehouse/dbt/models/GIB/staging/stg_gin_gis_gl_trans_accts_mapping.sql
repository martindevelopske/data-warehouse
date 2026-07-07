-- source: GIB.tq_gis.gin_gis_gl_trans_accts_mapping  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gggtm_code') AS gggtm_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gggtm_gggam_code') AS gggtm_gggam_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gggtm_gggap_code') AS gggtm_gggap_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gggtm_trnt_code') AS gggtm_trnt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gggtm_trnt_type') AS gggtm_trnt_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gggtm_btr_trans_code') AS gggtm_btr_trans_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gggtm_acc_no') AS gggtm_acc_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gggtm_contra_acc_no') AS gggtm_contra_acc_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gggtm_frgn_acc_no') AS gggtm_frgn_acc_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gggtm_frgn_contra_acc_no') AS gggtm_frgn_contra_acc_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_gis_gl_trans_accts_mapping'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
