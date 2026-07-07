-- source: CRM.tq_crm.hte_tqc_party_types  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pt_code')   AS pt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pt_created_date') AS pt_created_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pt_modified_date') AS pt_modified_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pt_org_code') AS pt_org_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pt_type_level') AS pt_type_level,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pt_created_by') AS pt_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pt_modified_by') AS pt_modified_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pt_type_name') AS pt_type_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pt_type_sht_desc') AS pt_type_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pt_type_visible') AS pt_type_visible,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'hte_tqc_party_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
