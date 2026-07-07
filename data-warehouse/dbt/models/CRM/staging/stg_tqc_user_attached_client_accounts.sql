-- source: CRM.tq_crm.tqc_user_attached_client_accounts  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'uaclnta_code') AS uaclnta_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'uaclnta_usr_code') AS uaclnta_usr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'uaclnta_clna_code') AS uaclnta_clna_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'uaclnta_clnty_type') AS uaclnta_clnty_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'uaclnta_assigned_date') AS uaclnta_assigned_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'uaclnta_assigned_by') AS uaclnta_assigned_by,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_user_attached_client_accounts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
