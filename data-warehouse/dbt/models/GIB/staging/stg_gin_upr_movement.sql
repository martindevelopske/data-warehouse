-- source: GIB.tq_gis.gin_upr_movement  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'upm_code')  AS upm_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'upm_pol_batch_no') AS upm_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'upm_pol_policy_no') AS upm_pol_policy_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'upm_up_post_batch_no') AS upm_up_post_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'upm_up_code') AS upm_up_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'upm_unearned_prem') AS upm_unearned_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'upm_unearned_direct') AS upm_unearned_direct,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'upm_unearned_treaty') AS upm_unearned_treaty,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'upm_unearned_facrein') AS upm_unearned_facrein,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'upm_unearned_facout') AS upm_unearned_facout,
  JSONExtractString(if(op = 'd', before_data, after_data), 'upm_date') AS upm_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_upr_movement'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
