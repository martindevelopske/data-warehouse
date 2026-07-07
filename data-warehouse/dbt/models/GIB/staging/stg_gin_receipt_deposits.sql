-- source: GIB.tq_gis.gin_receipt_deposits  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rde_code')  AS rde_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rde_pol_policy_no') AS rde_pol_policy_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rde_clnt_code') AS rde_clnt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rde_drcr') AS rde_drcr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rde_amount') AS rde_amount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rde_allocated_amt') AS rde_allocated_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rde_balance') AS rde_balance,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rde_received_from') AS rde_received_from,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rde_captured_by') AS rde_captured_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rde_captured_date') AS rde_captured_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rde_remarks') AS rde_remarks,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rde_rct_no') AS rde_rct_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rde_brh_code') AS rde_brh_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rde_ggt_trans_no') AS rde_ggt_trans_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rde_date') AS rde_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rde_receipt_no') AS rde_receipt_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rde_tran_type') AS rde_tran_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rde_cancelled') AS rde_cancelled,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rde_cancel_dt') AS rde_cancel_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rde_cancel_by') AS rde_cancel_by,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rde_cur_code') AS rde_cur_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rde_cur_rate') AS rde_cur_rate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rde_comm_inclusive') AS rde_comm_inclusive,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_receipt_deposits'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
