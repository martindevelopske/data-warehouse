-- source: CRM.tq_crm.tqc_user_attached_client_types  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'uaclty_code') AS uaclty_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'uaclty_usr_code') AS uaclty_usr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'uaclty_clnty_code') AS uaclty_clnty_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'uaclty_clnty_type') AS uaclty_clnty_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'uaclty_assigned_date') AS uaclty_assigned_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'uaclty_assigned_by') AS uaclty_assigned_by,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_user_attached_client_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
