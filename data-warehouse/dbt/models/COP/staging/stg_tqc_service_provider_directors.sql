-- source: COP.tq_crm.tqc_service_provider_directors  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'spd_code')) AS spd_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPD_SPR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPD_SPR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'spd_spr_code')) AS spd_spr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPD_YEAR'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPD_YEAR'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'spd_year')) AS spd_year,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPD_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPD_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'spd_name')) AS spd_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPD_QUALIFICATIONS'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPD_QUALIFICATIONS'), JSONExtractString(if(op = 'd', before_data, after_data), 'spd_qualifications')) AS spd_qualifications,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_service_provider_directors'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
