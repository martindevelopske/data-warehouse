-- source: CRM.tq_crm.hte_gin_clause  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cls_code')  AS cls_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cls_editable') AS cls_editable,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cls_heading') AS cls_heading,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cls_sht_desc') AS cls_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cls_type') AS cls_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cls_wording') AS cls_wording,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'hte_gin_clause'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
