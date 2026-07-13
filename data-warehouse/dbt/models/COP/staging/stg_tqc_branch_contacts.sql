-- source: COP.tq_crm.tqc_branch_contacts  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'TBC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TBC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tbc_code')) AS tbc_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TBC_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'TBC_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'tbc_name')) AS tbc_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TBC_DESIGNATION'), JSONExtractString(if(op = 'd', before_data, after_data), 'TBC_DESIGNATION'), JSONExtractString(if(op = 'd', before_data, after_data), 'tbc_designation')) AS tbc_designation,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TBC_MOBILE_NUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'TBC_MOBILE_NUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'tbc_mobile_number')) AS tbc_mobile_number,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TBC_TELEPHONE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TBC_TELEPHONE'), JSONExtractString(if(op = 'd', before_data, after_data), 'tbc_telephone')) AS tbc_telephone,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TBC_ID_NUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'TBC_ID_NUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'tbc_id_number')) AS tbc_id_number,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TBC_PHYSICAL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'TBC_PHYSICAL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'tbc_physical_address')) AS tbc_physical_address,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TBC_EMAIL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'TBC_EMAIL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'tbc_email_address')) AS tbc_email_address,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TBC_BRN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TBC_BRN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tbc_brn_code')) AS tbc_brn_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_branch_contacts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
