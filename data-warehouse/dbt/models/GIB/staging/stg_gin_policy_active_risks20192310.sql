-- source: GIB.tq_gis.gin_policy_active_risks20192310  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'polar_pol_batch_no') AS polar_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'polar_ipu_code') AS polar_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'polar_prev_batch_no') AS polar_prev_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'polar_ipu_id') AS polar_ipu_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'polar_pol_policy_no') AS polar_pol_policy_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'polar_prp_code') AS polar_prp_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_policy_active_risks20192310'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
