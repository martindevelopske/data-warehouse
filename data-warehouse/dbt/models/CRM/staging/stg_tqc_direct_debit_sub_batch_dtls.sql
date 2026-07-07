-- source: CRM.tq_crm.tqc_direct_debit_sub_batch_dtls  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ddsb_code') AS ddsb_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddsb_ddh_code') AS ddsb_ddh_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddsb_ddd_code') AS ddsb_ddd_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddsb_dsb_code') AS ddsb_dsb_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_direct_debit_sub_batch_dtls'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
