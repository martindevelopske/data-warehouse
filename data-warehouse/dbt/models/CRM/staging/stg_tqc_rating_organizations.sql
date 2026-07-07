-- source: CRM.tq_crm.tqc_rating_organizations  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rorg_code') AS rorg_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rorg_desc') AS rorg_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rorg_sht_desc') AS rorg_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rorg_contract_type') AS rorg_contract_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_rating_organizations'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
