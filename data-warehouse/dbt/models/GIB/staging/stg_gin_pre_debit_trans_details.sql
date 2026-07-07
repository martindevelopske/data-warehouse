-- source: GIB.tq_gis.gin_pre_debit_trans_details  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ptran_no')  AS ptran_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ptran_mtran_code') AS ptran_mtran_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ptran_date') AS ptran_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ptran_dc') AS ptran_dc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ptran_trnt_code') AS ptran_trnt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ptran_amount') AS ptran_amount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ptran_tran_acc') AS ptran_tran_acc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ptran_contra_acc') AS ptran_contra_acc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ptran_usrname') AS ptran_usrname,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ptran_pol_batch_no') AS ptran_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ptran_item_type') AS ptran_item_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ptran_scl_code') AS ptran_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ptran_pdp_code') AS ptran_pdp_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_pre_debit_trans_details'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
