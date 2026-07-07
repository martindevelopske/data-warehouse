-- source: GIB.tq_gis.test_upload_table  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'trans_date') AS trans_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'type')     AS type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'our_ref')  AS our_ref,
  JSONExtractString(if(op = 'd', before_data, after_data), 'other_ref') AS other_ref,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policy_claim_no') AS policy_claim_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cover_from') AS cover_from,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cover_to') AS cover_to,
  JSONExtractString(if(op = 'd', before_data, after_data), 'insured_payee') AS insured_payee,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'transaction_amt') AS transaction_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'stamp_duty') AS stamp_duty,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'training_levy') AS training_levy,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'phcf')      AS phcf,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'extras')    AS extras,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'whtx')      AS whtx,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'comm')      AS comm,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'net_amount') AS net_amount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'settlements') AS settlements,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'balance')   AS balance,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'test_upload_table'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
