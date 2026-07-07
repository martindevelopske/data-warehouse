-- source: GIB.tq_gis.gin_policy_risk_commissions  topic: GIB_tq_gis_high
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prc_code')  AS prc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prc_ipu_code') AS prc_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prc_pol_batch_no') AS prc_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prc_agn_code') AS prc_agn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prc_trans_code') AS prc_trans_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prc_act_code') AS prc_act_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prc_amount') AS prc_amount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prc_setup_rate') AS prc_setup_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prc_used_rate') AS prc_used_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prc_whtax_amount') AS prc_whtax_amount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prc_whtax_rate') AS prc_whtax_rate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prc_trnt_code') AS prc_trnt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prc_disc_type') AS prc_disc_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prc_disc_rate') AS prc_disc_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prc_disc_amount') AS prc_disc_amount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prc_group') AS prc_group,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prc_premium_amt') AS prc_premium_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prc_allowed_amt') AS prc_allowed_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prc_rounds') AS prc_rounds,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prc_override_comm') AS prc_override_comm,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prc_range_from') AS prc_range_from,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prc_range_to') AS prc_range_to,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prc_division_factor') AS prc_division_factor,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prc_rate_type') AS prc_rate_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_high
WHERE source_table = 'gin_policy_risk_commissions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
