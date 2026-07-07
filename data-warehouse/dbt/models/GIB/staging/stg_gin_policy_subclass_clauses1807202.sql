-- source: GIB.tq_gis.gin_policy_subclass_clauses1807202  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'poscl_cls_code') AS poscl_cls_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'poscl_sht_desc') AS poscl_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'poscl_heading') AS poscl_heading,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'poscl_scl_code') AS poscl_scl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'poscl_pol_policy_no') AS poscl_pol_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'poscl_cls_type') AS poscl_cls_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'poscl_clause') AS poscl_clause,
  JSONExtractString(if(op = 'd', before_data, after_data), 'poscl_cls_editable') AS poscl_cls_editable,
  JSONExtractString(if(op = 'd', before_data, after_data), 'poscl_new') AS poscl_new,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'poscl_pol_batch_no') AS poscl_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'poscl_code') AS poscl_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_policy_subclass_clauses1807202'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
