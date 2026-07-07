-- source: GIB.tq_gis.gin_pre_gl_transactions  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pgltran_no') AS pgltran_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pgltran_auth_date') AS pgltran_auth_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pgltran_dc') AS pgltran_dc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pgltran_trnt_code') AS pgltran_trnt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pgltran_amount') AS pgltran_amount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pgltran_pgltran_acc') AS pgltran_pgltran_acc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pgltran_contra_acc') AS pgltran_contra_acc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pgltran_amount_bcur') AS pgltran_amount_bcur,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pgltran_usrname') AS pgltran_usrname,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pgltran_tran_no') AS pgltran_tran_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pgltran_pol_policy_no') AS pgltran_pol_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pgltran_u_c_trans') AS pgltran_u_c_trans,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pgltran_claim_no') AS pgltran_claim_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pgltran_cur_code') AS pgltran_cur_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pgltran_cur_symbol') AS pgltran_cur_symbol,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pgltran_cur_rate') AS pgltran_cur_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pgltran_scl_code') AS pgltran_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pgltran_pro_code') AS pgltran_pro_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pgltran_btr_trans_code') AS pgltran_btr_trans_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pgltran_level') AS pgltran_level,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pgltran_brn_code') AS pgltran_brn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pgltran_type') AS pgltran_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pgltran_pdp_code') AS pgltran_pdp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pgltran_posted') AS pgltran_posted,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pgltran_div_code') AS pgltran_div_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_pre_gl_transactions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
