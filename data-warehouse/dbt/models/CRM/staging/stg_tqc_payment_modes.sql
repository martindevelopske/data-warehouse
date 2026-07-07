-- source: CRM.tq_crm.tqc_payment_modes  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pmod_code') AS pmod_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pmod_sht_desc') AS pmod_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pmod_desc') AS pmod_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pmod_naration') AS pmod_naration,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pmod_default') AS pmod_default,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pmod_display_gis') AS pmod_display_gis,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pmod_created_by') AS pmod_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pmod_created_date') AS pmod_created_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pmod_modified_by') AS pmod_modified_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pmod_modified_date') AS pmod_modified_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pmod_org_code') AS pmod_org_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_payment_modes'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
