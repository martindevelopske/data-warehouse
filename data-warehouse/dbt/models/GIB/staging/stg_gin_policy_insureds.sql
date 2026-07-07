-- source: GIB.tq_gis.gin_policy_insureds  topic: GIB_tq_gis_high
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'polin_code') AS polin_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'polin_pa') AS polin_pa,
  JSONExtractString(if(op = 'd', before_data, after_data), 'polin_pol_policy_no') AS polin_pol_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'polin_pol_ren_endos_no') AS polin_pol_ren_endos_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'polin_pol_batch_no') AS polin_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'polin_category') AS polin_category,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'polin_prp_code') AS polin_prp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'polin_interested_parties') AS polin_interested_parties,
  JSONExtractString(if(op = 'd', before_data, after_data), 'polin_new_insured') AS polin_new_insured,
  JSONExtractString(if(op = 'd', before_data, after_data), 'polin_comment') AS polin_comment,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'polin_pip_code') AS polin_pip_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'polin_endr_sub_type') AS polin_endr_sub_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_high
WHERE source_table = 'gin_policy_insureds'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
