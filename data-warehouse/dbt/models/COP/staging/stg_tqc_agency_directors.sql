-- source: COP.tq_crm.tqc_agency_directors  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'ADIR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ADIR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'adir_code')) AS adir_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ADIR_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ADIR_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'adir_agn_code')) AS adir_agn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ADIR_YEAR'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ADIR_YEAR'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'adir_year')) AS adir_year,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ADIR_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'ADIR_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'adir_name')) AS adir_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ADIR_QUALIFICATIONS'), JSONExtractString(if(op = 'd', before_data, after_data), 'ADIR_QUALIFICATIONS'), JSONExtractString(if(op = 'd', before_data, after_data), 'adir_qualifications')) AS adir_qualifications,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ADIR_PCT_HOLDG'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ADIR_PCT_HOLDG'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'adir_pct_holdg')) AS adir_pct_holdg,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ADIR_DESIGNATION'), JSONExtractString(if(op = 'd', before_data, after_data), 'ADIR_DESIGNATION'), JSONExtractString(if(op = 'd', before_data, after_data), 'adir_designation')) AS adir_designation,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ADIR_PRINCIPLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ADIR_PRINCIPLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'adir_principle')) AS adir_principle,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ADIR_COU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ADIR_COU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'adir_cou_code')) AS adir_cou_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ADIR_PHONE_NUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'ADIR_PHONE_NUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'adir_phone_number')) AS adir_phone_number,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_agency_directors'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
