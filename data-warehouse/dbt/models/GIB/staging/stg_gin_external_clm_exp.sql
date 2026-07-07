-- source: GIB.tq_gis.gin_external_clm_exp  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ece_prp_code') AS ece_prp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ece_insurer') AS ece_insurer,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ece_policy_no') AS ece_policy_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ece_year')  AS ece_year,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ece_risk_details') AS ece_risk_details,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ece_loss_amt') AS ece_loss_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ece_claim_paid') AS ece_claim_paid,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ece_remarks') AS ece_remarks,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ece_no_acc') AS ece_no_acc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ece_dmg_amt') AS ece_dmg_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ece_tp_amt') AS ece_tp_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ece_other_amt') AS ece_other_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ece_code')  AS ece_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_external_clm_exp'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
