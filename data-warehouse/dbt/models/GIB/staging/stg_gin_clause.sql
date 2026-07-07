-- source: GIB.tq_gis.gin_clause  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cls_code')  AS cls_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cls_sht_desc') AS cls_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cls_heading') AS cls_heading,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cls_wording') AS cls_wording,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cls_type') AS cls_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cls_editable') AS cls_editable,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cls_current') AS cls_current,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cls_wordings') AS cls_wordings,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cls_lien') AS cls_lien,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cls_ins')  AS cls_ins,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cls_edited_dt') AS cls_edited_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cls_edited_by') AS cls_edited_by,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cls_ordering') AS cls_ordering,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cls_version') AS cls_version,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cls_organization_code') AS cls_organization_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cls_merge') AS cls_merge,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_clause'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
