-- source: COP.tq_crm.tqc_direct_debit_sub_batch  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'DSB_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DSB_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'dsb_code')) AS dsb_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DSB_DD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DSB_DD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'dsb_dd_code')) AS dsb_dd_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DSB_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'DSB_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'dsb_created_by')) AS dsb_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DSB_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'DSB_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'dsb_created_date')) AS dsb_created_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DSB_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'DSB_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'dsb_status')) AS dsb_status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DSB_TOTAL_RECORDS'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DSB_TOTAL_RECORDS'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'dsb_total_records')) AS dsb_total_records,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DSB_RECEIPT_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'DSB_RECEIPT_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'dsb_receipt_no')) AS dsb_receipt_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DSB_RECEIPT_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'DSB_RECEIPT_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'dsb_receipt_date')) AS dsb_receipt_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DSB_RECEIPTED'), JSONExtractString(if(op = 'd', before_data, after_data), 'DSB_RECEIPTED'), JSONExtractString(if(op = 'd', before_data, after_data), 'dsb_receipted')) AS dsb_receipted,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DSB_ALLOC_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'DSB_ALLOC_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'dsb_alloc_status')) AS dsb_alloc_status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DD_GROSS_NET_CHARGE'), JSONExtractString(if(op = 'd', before_data, after_data), 'DD_GROSS_NET_CHARGE'), JSONExtractString(if(op = 'd', before_data, after_data), 'dd_gross_net_charge')) AS dd_gross_net_charge,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DSB_TOTAL_RECORDS_RECEIPTED'), JSONExtractString(if(op = 'd', before_data, after_data), 'DSB_TOTAL_RECORDS_RECEIPTED'), JSONExtractString(if(op = 'd', before_data, after_data), 'dsb_total_records_receipted')) AS dsb_total_records_receipted,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DSB_RECORDS_ALLOCATED'), JSONExtractString(if(op = 'd', before_data, after_data), 'DSB_RECORDS_ALLOCATED'), JSONExtractString(if(op = 'd', before_data, after_data), 'dsb_records_allocated')) AS dsb_records_allocated,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DSB_RECORDS_ALLOC_SUCCESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'DSB_RECORDS_ALLOC_SUCCESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'dsb_records_alloc_success')) AS dsb_records_alloc_success,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DSB_RECORDS_ALLOC_FAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'DSB_RECORDS_ALLOC_FAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'dsb_records_alloc_fail')) AS dsb_records_alloc_fail,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DSB_ALLOC_PERCENT'), JSONExtractString(if(op = 'd', before_data, after_data), 'DSB_ALLOC_PERCENT'), JSONExtractString(if(op = 'd', before_data, after_data), 'dsb_alloc_percent')) AS dsb_alloc_percent,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DSB_ALLOC_SUCCESS_PERC'), JSONExtractString(if(op = 'd', before_data, after_data), 'DSB_ALLOC_SUCCESS_PERC'), JSONExtractString(if(op = 'd', before_data, after_data), 'dsb_alloc_success_perc')) AS dsb_alloc_success_perc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_direct_debit_sub_batch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
