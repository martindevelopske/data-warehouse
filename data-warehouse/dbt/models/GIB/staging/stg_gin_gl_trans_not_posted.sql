-- source: GIB.tq_gis.gin_gl_trans_not_posted  topic: GIB_tq_gis_high
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gltran_tran_no') AS gltran_tran_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'description') AS description,
  JSONExtractString(if(op = 'd', before_data, after_data), 'user_name') AS user_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agent_code') AS agent_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'uw_or_clm') AS uw_or_clm,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_high
WHERE source_table = 'gin_gl_trans_not_posted'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
