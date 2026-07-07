-- source: CRM.tq_crm.tqc_mobile_pymnt_types  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mpt_code')  AS mpt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpt_sht_desc') AS mpt_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpt_desc') AS mpt_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mpt_min_amt_allowed') AS mpt_min_amt_allowed,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mpt_max_amt_allowed') AS mpt_max_amt_allowed,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mpt_cou_code') AS mpt_cou_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_mobile_pymnt_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
