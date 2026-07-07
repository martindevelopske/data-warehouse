-- source: GIB.tq_gis.gin_imported_receipts  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'imr_code')  AS imr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'imr_ref_no') AS imr_ref_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'imr_payee') AS imr_payee,
  JSONExtractString(if(op = 'd', before_data, after_data), 'imr_trans_date') AS imr_trans_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'imr_payment_mode') AS imr_payment_mode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'imr_control_account') AS imr_control_account,
  JSONExtractString(if(op = 'd', before_data, after_data), 'imr_narration') AS imr_narration,
  JSONExtractString(if(op = 'd', before_data, after_data), 'imr_currency') AS imr_currency,
  JSONExtractString(if(op = 'd', before_data, after_data), 'imr_agent_code') AS imr_agent_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'imr_branch') AS imr_branch,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'imr_paid_amount') AS imr_paid_amount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'imr_lta_amount') AS imr_lta_amount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'imr_lta_wthx') AS imr_lta_wthx,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'imr_training_levy') AS imr_training_levy,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'imr_stamp_duty') AS imr_stamp_duty,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'imr_wthx')  AS imr_wthx,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'imr_commission_levy') AS imr_commission_levy,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'imr_commission') AS imr_commission,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'imr_vat')   AS imr_vat,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'imr_phcf')  AS imr_phcf,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'imr_agency_fee_amt') AS imr_agency_fee_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'imr_policy_fee') AS imr_policy_fee,
  JSONExtractString(if(op = 'd', before_data, after_data), 'imr_exceptions') AS imr_exceptions,
  JSONExtractString(if(op = 'd', before_data, after_data), 'imr_transferred') AS imr_transferred,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_imported_receipts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
