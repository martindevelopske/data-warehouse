-- source: GIB.tq_gis.outstanding_policies  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmb_claim_no') AS cmb_claim_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cmb_pol_batch_no') AS cmb_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmb_pol_ren_endos_no') AS cmb_pol_ren_endos_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cmb_prp_code') AS cmb_prp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cmb_agnt_agent_code') AS cmb_agnt_agent_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cmb_brn_code') AS cmb_brn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'claim_paid') AS claim_paid,
  JSONExtractString(if(op = 'd', before_data, after_data), 'transaction_balance') AS transaction_balance,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cmb_ipu_code') AS cmb_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmb_loss_desc') AS cmb_loss_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmb_loss_date_time') AS cmb_loss_date_time,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cmb_ipu_id') AS cmb_ipu_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmb_pol_policy_no') AS cmb_pol_policy_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'outstanding_policies'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
