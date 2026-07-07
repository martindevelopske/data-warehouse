-- source: GIB.tq_gis.gin_gl_transactions  topic: GIB_tq_gis_high
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gltran_no') AS gltran_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gltran_auth_date') AS gltran_auth_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gltran_dc') AS gltran_dc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gltran_trnt_code') AS gltran_trnt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gltran_amount') AS gltran_amount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gltran_gltran_acc') AS gltran_gltran_acc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gltran_contra_acc') AS gltran_contra_acc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gltran_amount_bcur') AS gltran_amount_bcur,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gltran_usrname') AS gltran_usrname,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gltran_tran_no') AS gltran_tran_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gltran_pol_policy_no') AS gltran_pol_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gltran_u_c_trans') AS gltran_u_c_trans,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gltran_claim_no') AS gltran_claim_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gltran_cur_code') AS gltran_cur_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gltran_cur_symbol') AS gltran_cur_symbol,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gltran_cur_rate') AS gltran_cur_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gltran_scl_code') AS gltran_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gltran_pro_code') AS gltran_pro_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gltran_btr_trans_code') AS gltran_btr_trans_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gltran_level') AS gltran_level,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gltran_brn_code') AS gltran_brn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gltran_type') AS gltran_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gltran_posted') AS gltran_posted,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gltran_div_code') AS gltran_div_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gltran_location_code') AS gltran_location_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gltran_unit_code') AS gltran_unit_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gltran_pdl_code') AS gltran_pdl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'reposted') AS reposted,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gltran_description') AS gltran_description,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_high
WHERE source_table = 'gin_gl_transactions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
