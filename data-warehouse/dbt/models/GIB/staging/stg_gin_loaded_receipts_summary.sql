-- source: GIB.tq_gis.gin_loaded_receipts_summary  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'lrs_code')  AS lrs_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'lrs_trans_no') AS lrs_trans_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lrs_date') AS lrs_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lrs_cheque_no') AS lrs_cheque_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'lrs_amt')   AS lrs_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lrs_receipt_no') AS lrs_receipt_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lrs_receipt_date') AS lrs_receipt_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'lrs_allocated_amt') AS lrs_allocated_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lrs_done_by') AS lrs_done_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lrs_source') AS lrs_source,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_loaded_receipts_summary'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
