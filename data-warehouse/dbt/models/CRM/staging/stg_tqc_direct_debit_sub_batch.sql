-- source: CRM.tq_crm.tqc_direct_debit_sub_batch  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dsb_code')  AS dsb_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dsb_dd_code') AS dsb_dd_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dsb_created_by') AS dsb_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dsb_created_date') AS dsb_created_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dsb_status') AS dsb_status,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dsb_total_records') AS dsb_total_records,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dsb_receipt_no') AS dsb_receipt_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dsb_receipt_date') AS dsb_receipt_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dsb_receipted') AS dsb_receipted,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dsb_alloc_status') AS dsb_alloc_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dd_gross_net_charge') AS dd_gross_net_charge,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dsb_total_records_receipted') AS dsb_total_records_receipted,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dsb_records_allocated') AS dsb_records_allocated,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dsb_records_alloc_success') AS dsb_records_alloc_success,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dsb_records_alloc_fail') AS dsb_records_alloc_fail,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dsb_alloc_percent') AS dsb_alloc_percent,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dsb_alloc_success_perc') AS dsb_alloc_success_perc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_direct_debit_sub_batch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
