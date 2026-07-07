-- source: GIB.tq_gis.gin_policy_diary  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'pd_pol_policy_no') AS pd_pol_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pd_pol_ren_endos_no') AS pd_pol_ren_endos_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pd_pol_batch_no') AS pd_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pd_item')  AS pd_item,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pd_item_date') AS pd_item_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pd_tobedoneby_who') AS pd_tobedoneby_who,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pd_exp_done_date') AS pd_exp_done_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pd_actual_date') AS pd_actual_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pd_done')  AS pd_done,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pd_remarks') AS pd_remarks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pd_user')  AS pd_user,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pd_alp_proposal_no') AS pd_alp_proposal_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pd_ipu_code') AS pd_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pd_code')   AS pd_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_policy_diary'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
