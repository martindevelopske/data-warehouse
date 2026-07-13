-- source: COP.tq_crm.tqc_households  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'HH_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'HH_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'hh_id')) AS hh_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'HH_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'HH_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'hh_name')) AS hh_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'HH_HEAD'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'HH_HEAD'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'hh_head')) AS hh_head,
  if(JSONHas(if(op = 'd', before_data, after_data), 'HH_CREATED_BY'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'HH_CREATED_BY'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'hh_created_by')) AS hh_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'HH_DATE_CREATED'), JSONExtractString(if(op = 'd', before_data, after_data), 'HH_DATE_CREATED'), JSONExtractString(if(op = 'd', before_data, after_data), 'hh_date_created')) AS hh_date_created,
  if(JSONHas(if(op = 'd', before_data, after_data), 'HH_CATEGORY'), JSONExtractString(if(op = 'd', before_data, after_data), 'HH_CATEGORY'), JSONExtractString(if(op = 'd', before_data, after_data), 'hh_category')) AS hh_category,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_households'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
