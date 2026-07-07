-- source: GIB.tq_gis.gin_claim_diary  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'cd_cmb_claim_no') AS cd_cmb_claim_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cd_item')  AS cd_item,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cd_item_date') AS cd_item_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cd_tobedoneby_who') AS cd_tobedoneby_who,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cd_exp_done_date') AS cd_exp_done_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cd_actual_date') AS cd_actual_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cd_done')  AS cd_done,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cd_remarks') AS cd_remarks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cd_user')  AS cd_user,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_claim_diary'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
