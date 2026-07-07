-- source: CRM.tq_crm.tqc_camp_targets  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cmt_code')  AS cmt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cmt_acc_code') AS cmt_acc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmt_date') AS cmt_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cmt_cmp_code') AS cmt_cmp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmt_acc_type') AS cmt_acc_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_camp_targets'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
