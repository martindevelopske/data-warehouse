-- source: GIB.tq_gis.gin_transaction_types  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'trnt_code') AS trnt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trnt_desc') AS trnt_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trnt_gl_code') AS trnt_gl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trnt_type') AS trnt_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trnt_tl_lvl_code') AS trnt_tl_lvl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trnt_application_lvl') AS trnt_application_lvl,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trnt_scl_applicable') AS trnt_scl_applicable,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'trnt_reorder') AS trnt_reorder,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trnt_renewal_endos') AS trnt_renewal_endos,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trnt_mandatory') AS trnt_mandatory,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trnt_contra_gl_code') AS trnt_contra_gl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trnt_acc_type') AS trnt_acc_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trnt_apply_nb') AS trnt_apply_nb,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trnt_apply_sp') AS trnt_apply_sp,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trnt_apply_rn') AS trnt_apply_rn,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trnt_apply_en') AS trnt_apply_en,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trnt_apply_cn') AS trnt_apply_cn,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trnt_apply_ex') AS trnt_apply_ex,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trnt_apply_dc') AS trnt_apply_dc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trnt_apply_re') AS trnt_apply_re,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trnt_org_type') AS trnt_org_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trnt_appl_trans_type_lvl') AS trnt_appl_trans_type_lvl,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trnt_local_foreign_split') AS trnt_local_foreign_split,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trnt_frgn_acc_no') AS trnt_frgn_acc_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trnt_frgn_contra_acc_no') AS trnt_frgn_contra_acc_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trnt_trans_code') AS trnt_trans_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'trnt_organization_code') AS trnt_organization_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_transaction_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
