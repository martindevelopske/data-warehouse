-- source: GIB.tq_gis.pmu_account_balances  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtran_no')  AS mtran_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mtran_date') AS mtran_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mtran_ref_no') AS mtran_ref_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mtran_other_ref') AS mtran_other_ref,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mtran_tran_type') AS mtran_tran_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mtran_dc') AS mtran_dc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mtran_control_acc') AS mtran_control_acc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mtran_client_type') AS mtran_client_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtran_amount') AS mtran_amount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtran_balance') AS mtran_balance,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtran_settlement') AS mtran_settlement,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtran_net_amt') AS mtran_net_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mtran_client_polcy_no') AS mtran_client_polcy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mtran_posting_date') AS mtran_posting_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mtran_origin') AS mtran_origin,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtran_cur_code') AS mtran_cur_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mtran_cur_symbol') AS mtran_cur_symbol,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtran_cur_rate') AS mtran_cur_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtran_client_code') AS mtran_client_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mtran_authorised') AS mtran_authorised,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mtran_btr_trans_code') AS mtran_btr_trans_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'code')      AS code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'pmu_account_balances'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
