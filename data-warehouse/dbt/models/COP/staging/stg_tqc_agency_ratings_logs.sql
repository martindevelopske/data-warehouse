-- source: COP.tq_crm.tqc_agency_ratings_logs  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'ARL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ARL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'arl_code')) AS arl_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ARL_RORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ARL_RORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'arl_rorg_code')) AS arl_rorg_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ARL_ORS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ARL_ORS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'arl_ors_code')) AS arl_ors_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_agency_ratings_logs'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
