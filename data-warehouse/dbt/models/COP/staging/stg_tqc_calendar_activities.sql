-- source: COP.tq_crm.tqc_calendar_activities  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'CALA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CALA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cala_code')) AS cala_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CALA_LOCATION'), JSONExtractString(if(op = 'd', before_data, after_data), 'CALA_LOCATION'), JSONExtractString(if(op = 'd', before_data, after_data), 'cala_location')) AS cala_location,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CALA_TITLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CALA_TITLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'cala_title')) AS cala_title,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CALA_STARTADDDAYS'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CALA_STARTADDDAYS'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cala_startadddays')) AS cala_startadddays,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CALA_STARTHOUR'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CALA_STARTHOUR'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cala_starthour')) AS cala_starthour,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CALA_STARTMIN'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CALA_STARTMIN'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cala_startmin')) AS cala_startmin,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CALA_ENDADDDAYS'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CALA_ENDADDDAYS'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cala_endadddays')) AS cala_endadddays,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CALA_ENDADDHOURS'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CALA_ENDADDHOURS'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cala_endaddhours')) AS cala_endaddhours,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CALA_ENDADDMIN'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CALA_ENDADDMIN'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cala_endaddmin')) AS cala_endaddmin,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CALA_USER'), JSONExtractString(if(op = 'd', before_data, after_data), 'CALA_USER'), JSONExtractString(if(op = 'd', before_data, after_data), 'cala_user')) AS cala_user,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CALA_CREATE_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CALA_CREATE_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'cala_create_date')) AS cala_create_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CALA_MEMO'), JSONExtractString(if(op = 'd', before_data, after_data), 'CALA_MEMO'), JSONExtractString(if(op = 'd', before_data, after_data), 'cala_memo')) AS cala_memo,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CALA_END_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CALA_END_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'cala_end_date')) AS cala_end_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CALA_START_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CALA_START_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'cala_start_date')) AS cala_start_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_calendar_activities'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
