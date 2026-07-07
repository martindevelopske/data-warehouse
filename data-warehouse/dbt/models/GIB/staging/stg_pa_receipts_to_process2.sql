-- source: GIB.tq_gis.pa_receipts_to_process2  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prm_code')  AS prm_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prm_pol_batch_no') AS prm_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prm_date') AS prm_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prm_amt')   AS prm_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pol_instlmt_prem') AS pol_instlmt_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pol_instlmt_amt') AS pol_instlmt_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pol_os_prem_bal_amt') AS pol_os_prem_bal_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prm_pol_policy_no') AS prm_pol_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_ren_endos_no') AS pol_ren_endos_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prm_receipt_no') AS prm_receipt_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prm_receipt_date') AS prm_receipt_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prm_allocated_amt') AS prm_allocated_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prm_refund_amt') AS prm_refund_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prm_prem_pymt_amt') AS prm_prem_pymt_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prm_remarks') AS prm_remarks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prm_authorised') AS prm_authorised,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prm_authorised_by') AS prm_authorised_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prm_source') AS prm_source,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prm_loading_remarks') AS prm_loading_remarks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prm_error_message') AS prm_error_message,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_policy_status') AS pol_policy_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_current_status') AS pol_current_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_authosrised') AS pol_authosrised,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pol_os_instlmt_no') AS pol_os_instlmt_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pol_tot_instlmt') AS pol_tot_instlmt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_freq_of_payment') AS pol_freq_of_payment,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_paid_to_date') AS pol_paid_to_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'processed') AS processed,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'batchno')   AS batchno,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'pa_receipts_to_process2'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
