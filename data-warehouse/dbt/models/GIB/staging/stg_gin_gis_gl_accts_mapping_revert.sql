-- source: GIB.tq_gis.gin_gis_gl_accts_mapping_revert  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gggam_code') AS gggam_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gggam_gggap_code') AS gggam_gggap_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gggam_trnt_code') AS gggam_trnt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gggam_trnt_type') AS gggam_trnt_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gggam_acc_no') AS gggam_acc_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gggam_contra_acc_no') AS gggam_contra_acc_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gggam_frgn_acc_no') AS gggam_frgn_acc_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gggam_frgn_contra_acc_no') AS gggam_frgn_contra_acc_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_gis_gl_accts_mapping_revert'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
