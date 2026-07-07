-- source: CRM.tq_crm.tqc_c2b_mpesa_errors  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'c2be_code') AS c2be_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'c2be_trans_id') AS c2be_trans_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'c2be_invoice_no') AS c2be_invoice_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'c2be_errmsg') AS c2be_errmsg,
  JSONExtractString(if(op = 'd', before_data, after_data), 'c2be_msisdn') AS c2be_msisdn,
  JSONExtractString(if(op = 'd', before_data, after_data), 'c2be_date') AS c2be_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'c2be_billref_no') AS c2be_billref_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_c2b_mpesa_errors'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
