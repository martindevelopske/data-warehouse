-- source: GIB.tq_gis.gin_pre_debit_transaction_dtls  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pdtran_no') AS pdtran_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pdtran_mtran_code') AS pdtran_mtran_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pdtran_date') AS pdtran_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pdtran_dc') AS pdtran_dc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pdtran_trnt_code') AS pdtran_trnt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pdtran_amount') AS pdtran_amount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pdtran_tran_acc') AS pdtran_tran_acc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pdtran_contra_acc') AS pdtran_contra_acc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pdtran_usrname') AS pdtran_usrname,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pdtran_pol_batch_no') AS pdtran_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pdtran_item_type') AS pdtran_item_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pdtran_scl_code') AS pdtran_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pdtran_pdp_code') AS pdtran_pdp_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_pre_debit_transaction_dtls'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
