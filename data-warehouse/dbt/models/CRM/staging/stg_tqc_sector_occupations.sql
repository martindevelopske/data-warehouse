-- source: CRM.tq_crm.tqc_sector_occupations  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'occ_code')  AS occ_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'occ_sec_code') AS occ_sec_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'occ_sec_created_by') AS occ_sec_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'occ_sec_created_date') AS occ_sec_created_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'occ_sec_modified_by') AS occ_sec_modified_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'occ_sec_modified_date') AS occ_sec_modified_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'occ_sec_wef_date') AS occ_sec_wef_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'occ_sec_wet_date') AS occ_sec_wet_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sec_org_code') AS sec_org_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_sector_occupations'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
