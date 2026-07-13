-- source: COP.tq_crm.tqc_comments  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'CMNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CMNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cmnt_code')) AS cmnt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CMNT_PRP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CMNT_PRP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cmnt_prp_code')) AS cmnt_prp_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CMNT_COMMENT'), JSONExtractString(if(op = 'd', before_data, after_data), 'CMNT_COMMENT'), JSONExtractString(if(op = 'd', before_data, after_data), 'cmnt_comment')) AS cmnt_comment,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CMNT_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'CMNT_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'cmnt_status')) AS cmnt_status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CMNT_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'CMNT_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'cmnt_by')) AS cmnt_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CMNT_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CMNT_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'cmnt_date')) AS cmnt_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CMNT_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'CMNT_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'cmnt_wef')) AS cmnt_wef,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CMNT_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'CMNT_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'cmnt_wet')) AS cmnt_wet,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_comments'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
