-- source: GIB.tq_gis.gin_class_transactions  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'trac_scl_code') AS trac_scl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trac_acc_no') AS trac_acc_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trac_contra_acc') AS trac_contra_acc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trac_trnt_code') AS trac_trnt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trac_default') AS trac_default,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trac_ren_end') AS trac_ren_end,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'trac_order') AS trac_order,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trac_tl_lvl_code') AS trac_tl_lvl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trac_application_lvl') AS trac_application_lvl,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trac_trnt_type') AS trac_trnt_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_class_transactions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
