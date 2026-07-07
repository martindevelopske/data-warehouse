-- source: CRM.tq_crm.hte_tqc_branch_contacts  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tbc_brn_code') AS tbc_brn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tbc_code')  AS tbc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tbc_designation') AS tbc_designation,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tbc_email_address') AS tbc_email_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tbc_id_number') AS tbc_id_number,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tbc_mobile_number') AS tbc_mobile_number,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tbc_name') AS tbc_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tbc_physical_address') AS tbc_physical_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tbc_telephone') AS tbc_telephone,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'hte_tqc_branch_contacts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
