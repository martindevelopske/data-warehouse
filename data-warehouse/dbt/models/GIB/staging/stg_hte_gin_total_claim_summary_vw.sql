-- source: GIB.tq_gis.hte_gin_total_claim_summary_vw  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cmb_pol_batch_no') AS cmb_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cmb_prp_code') AS cmb_prp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'net_paid')  AS net_paid,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ost_reserve') AS ost_reserve,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'recoveries') AS recoveries,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'salvages')  AS salvages,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'total_payments') AS total_payments,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'total_reserve') AS total_reserve,
  JSONExtractString(if(op = 'd', before_data, after_data), 'claim_no') AS claim_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmb_pol_client_policy_no') AS cmb_pol_client_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmb_pol_ren_endos_no') AS cmb_pol_ren_endos_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'hte_gin_total_claim_summary_vw'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
