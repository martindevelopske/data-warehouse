-- source: GIB.tq_gis.gin_web_epay_transactions  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'epay_id')   AS epay_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'epay_ggts_ipay_ref_no') AS epay_ggts_ipay_ref_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'epay_date') AS epay_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'epay_trans_ref_no') AS epay_trans_ref_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'epay_pay_mode') AS epay_pay_mode,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'epay_amount') AS epay_amount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'epay_rct_amount') AS epay_rct_amount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'epay_email') AS epay_email,
  JSONExtractString(if(op = 'd', before_data, after_data), 'epay_mobile_no') AS epay_mobile_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'epay_prp_code') AS epay_prp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'epay_pol_batch_no') AS epay_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'epay_pol_policy_no') AS epay_pol_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'epay_desc') AS epay_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'epay_posted') AS epay_posted,
  JSONExtractString(if(op = 'd', before_data, after_data), 'epay_fully_paid') AS epay_fully_paid,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'epay_balance_amt') AS epay_balance_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'epay_3rdparty_status') AS epay_3rdparty_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'epay_tq_status') AS epay_tq_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'epay_tstamp') AS epay_tstamp,
  JSONExtractString(if(op = 'd', before_data, after_data), 'epay_wallet') AS epay_wallet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'epay_ggts_trans_no') AS epay_ggts_trans_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'epay_trans_code') AS epay_trans_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'epay_rct_no') AS epay_rct_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'epay_rct_code') AS epay_rct_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_epay_transactions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
