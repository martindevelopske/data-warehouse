-- source: COP.tq_crm.tqc_web_clnt_lifestyles  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'WLST_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'WLST_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'wlst_code')) AS wlst_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WLST_WCLNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'WLST_WCLNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'wlst_wclnt_code')) AS wlst_wclnt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WLST_HEIGHT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'WLST_HEIGHT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'wlst_height')) AS wlst_height,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WLST_WEIGHT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'WLST_WEIGHT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'wlst_weight')) AS wlst_weight,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WLST_HAZARDOUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'WLST_HAZARDOUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'wlst_hazardous')) AS wlst_hazardous,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WSLT_WTQUO_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'WSLT_WTQUO_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'wslt_wtquo_code')) AS wslt_wtquo_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WLST_WCLNT_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'WLST_WCLNT_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'wlst_wclnt_type')) AS wlst_wclnt_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WLST_HEIGHT_UNIT'), JSONExtractString(if(op = 'd', before_data, after_data), 'WLST_HEIGHT_UNIT'), JSONExtractString(if(op = 'd', before_data, after_data), 'wlst_height_unit')) AS wlst_height_unit,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WLST_WEIGHT_UNIT'), JSONExtractString(if(op = 'd', before_data, after_data), 'WLST_WEIGHT_UNIT'), JSONExtractString(if(op = 'd', before_data, after_data), 'wlst_weight_unit')) AS wlst_weight_unit,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WLST_BMI'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'WLST_BMI'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'wlst_bmi')) AS wlst_bmi,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WLST_PERIOD_ALCOHOL'), JSONExtractString(if(op = 'd', before_data, after_data), 'WLST_PERIOD_ALCOHOL'), JSONExtractString(if(op = 'd', before_data, after_data), 'wlst_period_alcohol')) AS wlst_period_alcohol,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WLST_ALCOHOL_FREQUENCY'), JSONExtractString(if(op = 'd', before_data, after_data), 'WLST_ALCOHOL_FREQUENCY'), JSONExtractString(if(op = 'd', before_data, after_data), 'wlst_alcohol_frequency')) AS wlst_alcohol_frequency,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WLST_ALCOHOL_QUANTITY'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'WLST_ALCOHOL_QUANTITY'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'wlst_alcohol_quantity')) AS wlst_alcohol_quantity,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WLST_CONSUME_ALCOHOL'), JSONExtractString(if(op = 'd', before_data, after_data), 'WLST_CONSUME_ALCOHOL'), JSONExtractString(if(op = 'd', before_data, after_data), 'wlst_consume_alcohol')) AS wlst_consume_alcohol,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WLST_PERIOD_TOBACCO'), JSONExtractString(if(op = 'd', before_data, after_data), 'WLST_PERIOD_TOBACCO'), JSONExtractString(if(op = 'd', before_data, after_data), 'wlst_period_tobacco')) AS wlst_period_tobacco,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WLST_TOBACCO_FREQUENCY'), JSONExtractString(if(op = 'd', before_data, after_data), 'WLST_TOBACCO_FREQUENCY'), JSONExtractString(if(op = 'd', before_data, after_data), 'wlst_tobacco_frequency')) AS wlst_tobacco_frequency,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WLST_TOBACCO_QUANTITY'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'WLST_TOBACCO_QUANTITY'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'wlst_tobacco_quantity')) AS wlst_tobacco_quantity,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WLST_CONSUME_TOBACCO'), JSONExtractString(if(op = 'd', before_data, after_data), 'WLST_CONSUME_TOBACCO'), JSONExtractString(if(op = 'd', before_data, after_data), 'wlst_consume_tobacco')) AS wlst_consume_tobacco,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WLST_TRAVELLED'), JSONExtractString(if(op = 'd', before_data, after_data), 'WLST_TRAVELLED'), JSONExtractString(if(op = 'd', before_data, after_data), 'wlst_travelled')) AS wlst_travelled,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WLST_HAZARD_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'WLST_HAZARD_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'wlst_hazard_desc')) AS wlst_hazard_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_web_clnt_lifestyles'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
