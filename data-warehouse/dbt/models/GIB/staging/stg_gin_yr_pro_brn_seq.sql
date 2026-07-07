-- source: GIB.tq_gis.gin_yr_pro_brn_seq  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ypb_pro_code') AS ypb_pro_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ypb_brn_code') AS ypb_brn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ypb_uwyr')  AS ypb_uwyr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ypb_code')  AS ypb_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ypb_acc_code') AS ypb_acc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ypb_seq_from') AS ypb_seq_from,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ypb_seq_to') AS ypb_seq_to,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ypb_last_pol_seq') AS ypb_last_pol_seq,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ypb_seq_grant_date') AS ypb_seq_grant_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ypb_seq_set_user') AS ypb_seq_set_user,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_yr_pro_brn_seq'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
