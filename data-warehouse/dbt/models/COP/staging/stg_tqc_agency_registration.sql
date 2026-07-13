-- source: COP.tq_crm.tqc_agency_registration  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'AREG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AREG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'areg_code')) AS areg_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AREG_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AREG_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'areg_agn_code')) AS areg_agn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AREG_YEAR'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AREG_YEAR'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'areg_year')) AS areg_year,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AREG_REG_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'AREG_REG_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'areg_reg_no')) AS areg_reg_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AREG_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'AREG_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'areg_wef')) AS areg_wef,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AREG_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'AREG_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'areg_wet')) AS areg_wet,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AREG_ACCEPTED'), JSONExtractString(if(op = 'd', before_data, after_data), 'AREG_ACCEPTED'), JSONExtractString(if(op = 'd', before_data, after_data), 'areg_accepted')) AS areg_accepted,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AREG_GRACE_PRD'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AREG_GRACE_PRD'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'areg_grace_prd')) AS areg_grace_prd,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_agency_registration'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
