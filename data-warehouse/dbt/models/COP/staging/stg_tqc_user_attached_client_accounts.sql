-- source: COP.tq_crm.tqc_user_attached_client_accounts  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'UACLNTA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'UACLNTA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'uaclnta_code')) AS uaclnta_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'UACLNTA_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'UACLNTA_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'uaclnta_usr_code')) AS uaclnta_usr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'UACLNTA_CLNA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'UACLNTA_CLNA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'uaclnta_clna_code')) AS uaclnta_clna_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'UACLNTA_CLNTY_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'UACLNTA_CLNTY_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'uaclnta_clnty_type')) AS uaclnta_clnty_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'UACLNTA_ASSIGNED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'UACLNTA_ASSIGNED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'uaclnta_assigned_date')) AS uaclnta_assigned_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'UACLNTA_ASSIGNED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'UACLNTA_ASSIGNED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'uaclnta_assigned_by')) AS uaclnta_assigned_by,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_user_attached_client_accounts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
