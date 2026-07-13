-- source: COP.tq_crm.tqc_service_provider_reg  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'SREG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SREG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sreg_code')) AS sreg_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SREG_SPR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SREG_SPR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sreg_spr_code')) AS sreg_spr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SREG_YEAR'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SREG_YEAR'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sreg_year')) AS sreg_year,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SREG_LICENCE_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'SREG_LICENCE_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'sreg_licence_no')) AS sreg_licence_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SREG_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'SREG_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'sreg_wef')) AS sreg_wef,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SREG_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'SREG_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'sreg_wet')) AS sreg_wet,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SREG_ACCEPTED'), JSONExtractString(if(op = 'd', before_data, after_data), 'SREG_ACCEPTED'), JSONExtractString(if(op = 'd', before_data, after_data), 'sreg_accepted')) AS sreg_accepted,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_service_provider_reg'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
