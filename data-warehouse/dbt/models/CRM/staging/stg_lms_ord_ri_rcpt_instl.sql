-- source: CRM.tq_crm.lms_ord_ri_rcpt_instl  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'orri_code') AS orri_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'orri_opri_code') AS orri_opri_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'orri_prts_code') AS orri_prts_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'orri_amount') AS orri_amount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'orri_date') AS orri_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'lms_ord_ri_rcpt_instl'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
