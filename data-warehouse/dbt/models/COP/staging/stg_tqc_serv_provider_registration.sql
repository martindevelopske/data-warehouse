-- source: COP.tq_crm.tqc_serv_provider_registration  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPREG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPREG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'spreg_code')) AS spreg_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPREG_SPR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPREG_SPR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'spreg_spr_code')) AS spreg_spr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPREG_YEAR'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPREG_YEAR'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'spreg_year')) AS spreg_year,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPREG_REG_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPREG_REG_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'spreg_reg_no')) AS spreg_reg_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPREG_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPREG_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'spreg_wef')) AS spreg_wef,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPREG_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPREG_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'spreg_wet')) AS spreg_wet,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPREG_ACCEPTED'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPREG_ACCEPTED'), JSONExtractString(if(op = 'd', before_data, after_data), 'spreg_accepted')) AS spreg_accepted,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPREG_GRACE_PRD'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPREG_GRACE_PRD'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'spreg_grace_prd')) AS spreg_grace_prd,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_serv_provider_registration'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
