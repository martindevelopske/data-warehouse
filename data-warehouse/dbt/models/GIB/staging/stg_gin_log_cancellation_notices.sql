-- source: GIB.tq_gis.gin_log_cancellation_notices  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'glcn_code') AS glcn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'glcn_date') AS glcn_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'glcn_pol_batch_no') AS glcn_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'glcn_agn_code') AS glcn_agn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'glcn_client_code') AS glcn_client_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'glcn_brn_code') AS glcn_brn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'glcn_mail_sent') AS glcn_mail_sent,
  JSONExtractString(if(op = 'd', before_data, after_data), 'glcn_mail_sent_date') AS glcn_mail_sent_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'glcn_outstanding_balance') AS glcn_outstanding_balance,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'glcn_outdanding_days') AS glcn_outdanding_days,
  JSONExtractString(if(op = 'd', before_data, after_data), 'glcn_mail_recepient') AS glcn_mail_recepient,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'glcn_mail_sent_count') AS glcn_mail_sent_count,
  JSONExtractString(if(op = 'd', before_data, after_data), 'glcn_mail_error') AS glcn_mail_error,
  JSONExtractString(if(op = 'd', before_data, after_data), 'glcn_curr_symbol') AS glcn_curr_symbol,
  JSONExtractString(if(op = 'd', before_data, after_data), 'glcn_policy_cancelled') AS glcn_policy_cancelled,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'glcn_cancelled_batch_no') AS glcn_cancelled_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'glcn_cc_eternal') AS glcn_cc_eternal,
  JSONExtractString(if(op = 'd', before_data, after_data), 'glcn_cc_email') AS glcn_cc_email,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'glcn_mtran_balance') AS glcn_mtran_balance,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'glcn_mtran_net_amt') AS glcn_mtran_net_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'glcn_mail_sent_ext') AS glcn_mail_sent_ext,
  JSONExtractString(if(op = 'd', before_data, after_data), 'glcn_bcc_eternal') AS glcn_bcc_eternal,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_log_cancellation_notices'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
