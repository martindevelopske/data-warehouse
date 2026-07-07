-- source: GIB.tq_gis.gin_claim_payment_loading  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clp_code')  AS clp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clp_payee') AS clp_payee,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clp_payment_amount') AS clp_payment_amount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clp_ref_number') AS clp_ref_number,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clp_uw_year') AS clp_uw_year,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clp_pay_date') AS clp_pay_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clp_pay_type') AS clp_pay_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clp_branch') AS clp_branch,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clp_bank_code') AS clp_bank_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clp_account_number') AS clp_account_number,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clp_loaded') AS clp_loaded,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clp_remarks') AS clp_remarks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clp_paymethod') AS clp_paymethod,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clp_cbp_code') AS clp_cbp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clp_cur_code') AS clp_cur_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clp_trans_no') AS clp_trans_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_claim_payment_loading'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
