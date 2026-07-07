-- source: CRM.tq_crm.hte_tqc_bank_regions  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bnkr_agn_code') AS bnkr_agn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bnkr_code') AS bnkr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bnkr_org_code') AS bnkr_org_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bnkr_reg_code') AS bnkr_reg_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bnkr_wef') AS bnkr_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bnkr_wet') AS bnkr_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bnkr_name') AS bnkr_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bnkr_sht_desc') AS bnkr_sht_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'hte_tqc_bank_regions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
