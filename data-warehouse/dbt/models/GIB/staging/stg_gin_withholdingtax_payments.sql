-- source: GIB.tq_gis.gin_withholdingtax_payments  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'withtp_code') AS withtp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'withtp_agn_code') AS withtp_agn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'withtp_date') AS withtp_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'withtp_amt') AS withtp_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'withtp_paid') AS withtp_paid,
  JSONExtractString(if(op = 'd', before_data, after_data), 'withtp_paid_chq_date') AS withtp_paid_chq_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'withtp_paid_chq_no') AS withtp_paid_chq_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'withtp_paid_vchr_no') AS withtp_paid_vchr_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'withtp_trans_no') AS withtp_trans_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'withtp_brn_code') AS withtp_brn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'withtp_bru_code') AS withtp_bru_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'withtp_prepared_by') AS withtp_prepared_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'withtp_authorized') AS withtp_authorized,
  JSONExtractString(if(op = 'd', before_data, after_data), 'withtp_authorized_by') AS withtp_authorized_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'withtp_authorize_date') AS withtp_authorize_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'withtp_cr_mtran_no') AS withtp_cr_mtran_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'withtp_dr_mtran_no') AS withtp_dr_mtran_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'withtp_cr_ref_no') AS withtp_cr_ref_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'withtp_dr_ref_no') AS withtp_dr_ref_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'withtp_checked') AS withtp_checked,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'withtp_cur_code') AS withtp_cur_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'withtp_act_type') AS withtp_act_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'withtp_scl_code') AS withtp_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'withtp_vapdt_code') AS withtp_vapdt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'withtp_withdrawn_by') AS withtp_withdrawn_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'withtp_withdraw_date') AS withtp_withdraw_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'withtp_withdrawn') AS withtp_withdrawn,
  JSONExtractString(if(op = 'd', before_data, after_data), 'withtp_claim_no') AS withtp_claim_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_withholdingtax_payments'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
