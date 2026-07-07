-- source: GIB.tq_gis.pareceiptswithissues4_1  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prm_code')  AS prm_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prm_date') AS prm_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prm_amt')   AS prm_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prm_pol_batch_no') AS prm_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prm_receipt_no') AS prm_receipt_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prm_receipt_date') AS prm_receipt_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prm_pol_policy_no') AS prm_pol_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_policy_no') AS pol_policy_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pol_batch_no') AS pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_policy_status') AS pol_policy_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_reinsured') AS pol_reinsured,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prm_error_message') AS prm_error_message,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'pareceiptswithissues4_1'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
