-- source: COP.tq_crm.tqc_agency_alert_types  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGAT_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AGAT_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'agat_id')) AS agat_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGAT_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGAT_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'agat_name')) AS agat_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGAT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGAT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'agat_desc')) AS agat_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_agency_alert_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
