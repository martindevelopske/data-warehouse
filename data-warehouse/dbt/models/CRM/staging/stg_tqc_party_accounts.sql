-- source: CRM.tq_crm.tqc_party_accounts  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpa_code')  AS tpa_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tpa_wef')  AS tpa_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tpa_wet')  AS tpa_wet,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpa_party_code') AS tpa_party_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpa_act_code') AS tpa_act_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpa_account_code') AS tpa_account_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tpa_status') AS tpa_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tpa_entity_type') AS tpa_entity_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tpa_category') AS tpa_category,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpa_org_code') AS tpa_org_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tpa_modified_by') AS tpa_modified_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tpa_modified_date') AS tpa_modified_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tpa_created_date') AS tpa_created_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tpa_created_by') AS tpa_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tpa_account_system') AS tpa_account_system,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_party_accounts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
