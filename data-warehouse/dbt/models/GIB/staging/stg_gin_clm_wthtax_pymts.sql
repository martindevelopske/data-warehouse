-- source: GIB.tq_gis.gin_clm_wthtax_pymts  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'withtp_code') AS withtp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'withtp_apco_cor_code') AS withtp_apco_cor_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'withtp_date') AS withtp_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'withtp_amt') AS withtp_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'withtp_paid') AS withtp_paid,
  JSONExtractString(if(op = 'd', before_data, after_data), 'withtp_paid_chq_date') AS withtp_paid_chq_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'withtp_paid_chq_no') AS withtp_paid_chq_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'withtp_paid_vchr_no') AS withtp_paid_vchr_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'withtp_brn_code') AS withtp_brn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'withtp_bru_code') AS withtp_bru_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'withtp_prepared_by') AS withtp_prepared_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'withtp_authorized') AS withtp_authorized,
  JSONExtractString(if(op = 'd', before_data, after_data), 'withtp_authorized_by') AS withtp_authorized_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'withtp_authorize_date') AS withtp_authorize_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'withtp_checked') AS withtp_checked,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'withtp_cur_code') AS withtp_cur_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'withtp_scl_code') AS withtp_scl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'withtp_voucher_no') AS withtp_voucher_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'withtp_prepared') AS withtp_prepared,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'withtp_gross_amt') AS withtp_gross_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'withtp_withtp_code') AS withtp_withtp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'withtp_cpdt_code') AS withtp_cpdt_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_clm_wthtax_pymts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
