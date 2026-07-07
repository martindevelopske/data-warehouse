-- source: CRM.tq_crm.tqc_sectors  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sec_code')  AS sec_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sec_sht_desc') AS sec_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sec_name') AS sec_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sec_created_by') AS sec_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sec_created_date') AS sec_created_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sec_modified_by') AS sec_modified_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sec_modified_date') AS sec_modified_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sec_wef_date') AS sec_wef_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sec_wet_date') AS sec_wet_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sec_org_code') AS sec_org_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_sectors'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
