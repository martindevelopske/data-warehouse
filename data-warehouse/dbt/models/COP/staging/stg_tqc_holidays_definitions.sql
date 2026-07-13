-- source: COP.tq_crm.tqc_holidays_definitions  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'THD_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'THD_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'thd_desc')) AS thd_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'THD_DAY'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'THD_DAY'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'thd_day')) AS thd_day,
  if(JSONHas(if(op = 'd', before_data, after_data), 'THD_MON'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'THD_MON'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'thd_mon')) AS thd_mon,
  if(JSONHas(if(op = 'd', before_data, after_data), 'THD_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'THD_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'thd_status')) AS thd_status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'THD_COU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'THD_COU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'thd_cou_code')) AS thd_cou_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'THD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'THD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'thd_code')) AS thd_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_holidays_definitions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
