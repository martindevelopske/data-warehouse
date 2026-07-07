-- source: GIB.tq_gis.ik_clm_doc_checklist  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clmdoc_code') AS clmdoc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clmdoc_type') AS clmdoc_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clmdoc_spec_area') AS clmdoc_spec_area,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clmdoc_required_doc') AS clmdoc_required_doc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'ik_clm_doc_checklist'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
