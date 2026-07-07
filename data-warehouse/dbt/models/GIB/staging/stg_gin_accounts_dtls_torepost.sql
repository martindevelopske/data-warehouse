-- source: GIB.tq_gis.gin_accounts_dtls_torepost  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'control_account') AS control_account,
  JSONExtractString(if(op = 'd', before_data, after_data), 'account_type') AS account_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'debit_balance') AS debit_balance,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'credit_balance') AS credit_balance,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'receipt_allocated_amnt') AS receipt_allocated_amnt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'receiptno') AS receiptno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'debittrano') AS debittrano,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'credittrano') AS credittrano,
  JSONExtractString(if(op = 'd', before_data, after_data), 'crmtranno') AS crmtranno,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_accounts_dtls_torepost'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
