-- source: GIB.tq_gis.gin_prop_qout_diary  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'pqd_alp_proposal_no') AS pqd_alp_proposal_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pqd_item_date') AS pqd_item_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pqd_item') AS pqd_item,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pqd_tobedoneby_who') AS pqd_tobedoneby_who,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pqd_exp_done_date') AS pqd_exp_done_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pqd_actual_date') AS pqd_actual_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pqd_done')  AS pqd_done,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pqd_remarks') AS pqd_remarks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pqd_user') AS pqd_user,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_prop_qout_diary'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
