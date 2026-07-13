-- source: COP.tq_crm.tqc_user_attached_client_types  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'UACLTY_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'UACLTY_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'uaclty_code')) AS uaclty_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'UACLTY_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'UACLTY_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'uaclty_usr_code')) AS uaclty_usr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'UACLTY_CLNTY_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'UACLTY_CLNTY_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'uaclty_clnty_code')) AS uaclty_clnty_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'UACLTY_CLNTY_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'UACLTY_CLNTY_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'uaclty_clnty_type')) AS uaclty_clnty_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'UACLTY_ASSIGNED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'UACLTY_ASSIGNED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'uaclty_assigned_date')) AS uaclty_assigned_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'UACLTY_ASSIGNED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'UACLTY_ASSIGNED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'uaclty_assigned_by')) AS uaclty_assigned_by,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_user_attached_client_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
