-- source: GIB.tq_gis.aki_claims_values_tb  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmb_claim_no') AS cmb_claim_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmb_pol_policy_no') AS cmb_pol_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'loss_type') AS loss_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'recovered') AS recovered,
  JSONExtractString(if(op = 'd', before_data, after_data), 'recovery_step') AS recovery_step,
  JSONExtractString(if(op = 'd', before_data, after_data), 'write_off') AS write_off,
  JSONExtractString(if(op = 'd', before_data, after_data), 'salvage_retained') AS salvage_retained,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gross_reserve') AS gross_reserve,
  JSONExtractString(if(op = 'd', before_data, after_data), 'initial_reserve') AS initial_reserve,
  JSONExtractString(if(op = 'd', before_data, after_data), 'est_date') AS est_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'claim_payments') AS claim_payments,
  JSONExtractString(if(op = 'd', before_data, after_data), 'current_reserve') AS current_reserve,
  JSONExtractString(if(op = 'd', before_data, after_data), 'recoveries') AS recoveries,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'aki_claims_values_tb'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
