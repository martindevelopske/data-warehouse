-- source: GIB.tq_gis.gin_transaction_details  topic: GIB_tq_gis_high
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tran_no')   AS tran_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tran_mtran_code') AS tran_mtran_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tran_date') AS tran_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tran_dc')  AS tran_dc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tran_trnt_code') AS tran_trnt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tran_amount') AS tran_amount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tran_tran_acc') AS tran_tran_acc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tran_contra_acc') AS tran_contra_acc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tran_usrname') AS tran_usrname,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tran_pol_batch_no') AS tran_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tran_item_type') AS tran_item_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tran_scl_code') AS tran_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tran_agn_code') AS tran_agn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tran_act_code') AS tran_act_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_high
WHERE source_table = 'gin_transaction_details'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
