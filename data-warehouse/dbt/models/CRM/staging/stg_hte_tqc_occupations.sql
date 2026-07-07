-- source: CRM.tq_crm.hte_tqc_occupations  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crt_org_code') AS crt_org_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'occ_code')  AS occ_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'occ_created_date') AS occ_created_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'occ_modified_date') AS occ_modified_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'occ_wef_date') AS occ_wef_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'occ_wet_date') AS occ_wet_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'occ_created_by') AS occ_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'occ_modified_by') AS occ_modified_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'occ_name') AS occ_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'occ_sht_desc') AS occ_sht_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'hte_tqc_occupations'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
