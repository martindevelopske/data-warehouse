-- source: GIB.tq_gis.gin_pol_other_charges  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pchg_code') AS pchg_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pchg_risk_applicable') AS pchg_risk_applicable,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pchg_pol_batch_no') AS pchg_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pchg_date') AS pchg_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pchg_amount') AS pchg_amount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pchg_whtx_amt') AS pchg_whtx_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pchg_net_amount') AS pchg_net_amount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pchg_paid') AS pchg_paid,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pchg_remarks') AS pchg_remarks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pchg_prepared_by') AS pchg_prepared_by,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pchg_agn_code') AS pchg_agn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pchg_clnt_code') AS pchg_clnt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pchg_whtx_rate') AS pchg_whtx_rate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pchg_authorised') AS pchg_authorised,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pchg_auth_by') AS pchg_auth_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pchg_ref_no') AS pchg_ref_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pchg_payment_date') AS pchg_payment_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pchg_trnt_code') AS pchg_trnt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pchg_cur_code') AS pchg_cur_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pchg_brn_code') AS pchg_brn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pchg_prev_pchg_code') AS pchg_prev_pchg_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pchg_tran_type') AS pchg_tran_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pchg_ggt_trans_no') AS pchg_ggt_trans_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_pol_other_charges'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
