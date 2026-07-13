-- source: COP.tq_crm.tqc_email_dms_reports  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMRPT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'EMRPT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'emrpt_code')) AS emrpt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMRPT_SPRR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'EMRPT_SPRR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'emrpt_sprr_code')) AS emrpt_sprr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMRPT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'EMRPT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'emrpt_desc')) AS emrpt_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMRPT_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'EMRPT_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'emrpt_type')) AS emrpt_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_email_dms_reports'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
