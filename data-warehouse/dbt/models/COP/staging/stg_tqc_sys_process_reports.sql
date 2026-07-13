-- source: COP.tq_crm.tqc_sys_process_reports  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPRR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPRR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sprr_code')) AS sprr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPRR_RPT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPRR_RPT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sprr_rpt_code')) AS sprr_rpt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPRR_SPRC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPRR_SPRC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sprr_sprc_code')) AS sprr_sprc_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPRR_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPRR_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'sprr_desc')) AS sprr_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPRR_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPRR_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'sprr_type')) AS sprr_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPRR_SDT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPRR_SDT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sprr_sdt_code')) AS sprr_sdt_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_sys_process_reports'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
