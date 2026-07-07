-- source: CRM.tq_crm.hte_tqc_agency_accounts  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'aga_agn_code') AS aga_agn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'aga_code')  AS aga_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aga_date_created') AS aga_date_created,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'aga_div_code') AS aga_div_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aga_modified_date') AS aga_modified_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aga_wef')  AS aga_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aga_wet')  AS aga_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aga_created_by') AS aga_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aga_modified_by') AS aga_modified_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aga_name') AS aga_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aga_remarks') AS aga_remarks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aga_sht_desc') AS aga_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aga_status') AS aga_status,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'hte_tqc_agency_accounts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
