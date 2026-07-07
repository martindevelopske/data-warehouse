-- source: CRM.tq_crm.hte_tqc_postal_codes  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pst_code')  AS pst_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pst_twn_code') AS pst_twn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pst_desc') AS pst_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pst_zip_code') AS pst_zip_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'hte_tqc_postal_codes'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
