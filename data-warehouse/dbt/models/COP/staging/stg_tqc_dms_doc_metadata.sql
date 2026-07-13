-- source: COP.tq_crm.tqc_dms_doc_metadata  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'DDM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DDM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ddm_code')) AS ddm_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DDM_SDT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DDM_SDT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ddm_sdt_code')) AS ddm_sdt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DDM_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'DDM_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'ddm_name')) AS ddm_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DDM_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'DDM_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'ddm_desc')) AS ddm_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DDM_MAPPED'), JSONExtractString(if(op = 'd', before_data, after_data), 'DDM_MAPPED'), JSONExtractString(if(op = 'd', before_data, after_data), 'ddm_mapped')) AS ddm_mapped,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_dms_doc_metadata'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
