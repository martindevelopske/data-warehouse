-- source: COP.tq_crm.tqc_lead_comments  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'LCMNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'LCMNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'lcmnt_code')) AS lcmnt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LCMNT_LDS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'LCMNT_LDS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'lcmnt_lds_code')) AS lcmnt_lds_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LCMNT_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'LCMNT_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'lcmnt_usr_code')) AS lcmnt_usr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LCMNT_COMMENT'), JSONExtractString(if(op = 'd', before_data, after_data), 'LCMNT_COMMENT'), JSONExtractString(if(op = 'd', before_data, after_data), 'lcmnt_comment')) AS lcmnt_comment,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LCMNT_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'LCMNT_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'lcmnt_date')) AS lcmnt_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LCMNT_USR_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'LCMNT_USR_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'lcmnt_usr_name')) AS lcmnt_usr_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LCMNT_DISPOSITION'), JSONExtractString(if(op = 'd', before_data, after_data), 'LCMNT_DISPOSITION'), JSONExtractString(if(op = 'd', before_data, after_data), 'lcmnt_disposition')) AS lcmnt_disposition,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_lead_comments'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
