-- source: COP.tq_crm.hte_tqc_brnch_divisions  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')) AS rn_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BDIV_BRN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BDIV_BRN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bdiv_brn_code')) AS bdiv_brn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BDIV_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BDIV_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bdiv_code')) AS bdiv_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BDIV_DIV_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BDIV_DIV_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bdiv_div_code')) AS bdiv_div_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BDIV_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'BDIV_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'bdiv_wef')) AS bdiv_wef,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BDIV_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'BDIV_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'bdiv_wet')) AS bdiv_wet,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'hte_tqc_brnch_divisions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
