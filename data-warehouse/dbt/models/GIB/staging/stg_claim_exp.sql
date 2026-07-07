-- source: GIB.tq_gis.claim_exp  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pr_no')     AS pr_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pr_code')   AS pr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pr_policy_no') AS pr_policy_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pr_prem_year') AS pr_prem_year,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pr_premium') AS pr_premium,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pr_claim_paid') AS pr_claim_paid,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pr_claims_os') AS pr_claims_os,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pr_claims_recovered') AS pr_claims_recovered,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pr_os_ratio') AS pr_os_ratio,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pr_paid_ratio') AS pr_paid_ratio,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pr_brn_code') AS pr_brn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pr_agn_code') AS pr_agn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pr_prp_code') AS pr_prp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pr_pro_code') AS pr_pro_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pr_prop_prp') AS pr_prop_prp,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pr_comm_amt') AS pr_comm_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pr_man_exp') AS pr_man_exp,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pr_net_prem') AS pr_net_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pr_total_clms') AS pr_total_clms,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pr_wef_dt') AS pr_wef_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pr_wet_dt') AS pr_wet_dt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'claim_exp'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
