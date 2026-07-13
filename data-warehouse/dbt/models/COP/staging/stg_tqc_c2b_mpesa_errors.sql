-- source: COP.tq_crm.tqc_c2b_mpesa_errors  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'C2BE_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'C2BE_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'c2be_code')) AS c2be_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'C2BE_TRANS_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'C2BE_TRANS_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'c2be_trans_id')) AS c2be_trans_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'C2BE_INVOICE_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'C2BE_INVOICE_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'c2be_invoice_no')) AS c2be_invoice_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'C2BE_ERRMSG'), JSONExtractString(if(op = 'd', before_data, after_data), 'C2BE_ERRMSG'), JSONExtractString(if(op = 'd', before_data, after_data), 'c2be_errmsg')) AS c2be_errmsg,
  if(JSONHas(if(op = 'd', before_data, after_data), 'C2BE_MSISDN'), JSONExtractString(if(op = 'd', before_data, after_data), 'C2BE_MSISDN'), JSONExtractString(if(op = 'd', before_data, after_data), 'c2be_msisdn')) AS c2be_msisdn,
  if(JSONHas(if(op = 'd', before_data, after_data), 'C2BE_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'C2BE_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'c2be_date')) AS c2be_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'C2BE_BILLREF_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'C2BE_BILLREF_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'c2be_billref_no')) AS c2be_billref_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_c2b_mpesa_errors'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
