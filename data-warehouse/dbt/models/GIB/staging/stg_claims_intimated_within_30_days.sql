-- source: GIB.tq_gis.claims_intimated_within_30_days  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmb_claim_no') AS cmb_claim_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cmb_pol_batch_no') AS cmb_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rskrg_ipu_property_id') AS rskrg_ipu_property_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmb_loss_date_time') AS cmb_loss_date_time,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pr_wef_dt') AS pr_wef_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmb_pol_policy_no') AS cmb_pol_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rskrg_pol_ren_endos_no') AS rskrg_pol_ren_endos_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'claims_intimated') AS claims_intimated,
  JSONExtractString(if(op = 'd', before_data, after_data), 'date_diff') AS date_diff,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cmb_ipu_code') AS cmb_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmb_loss_desc') AS cmb_loss_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cmb_ipu_id') AS cmb_ipu_id,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'claims_intimated_within_30_days'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
