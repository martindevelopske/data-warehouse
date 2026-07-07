-- source: GIB.tq_gis.claims_adjust_100121  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'ca_claim_no') AS ca_claim_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ca_policy_no') AS ca_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ca_client') AS ca_client,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ca_os_reserve') AS ca_os_reserve,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ca_revised_amt') AS ca_revised_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ca_movement') AS ca_movement,
  JSONExtractString(if(op = 'd', before_data, after_data), 'adjusted') AS adjusted,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ca_confirmed') AS ca_confirmed,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'claims_adjust_100121'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
