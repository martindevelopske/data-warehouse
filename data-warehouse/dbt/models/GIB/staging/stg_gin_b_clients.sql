-- source: GIB.tq_gis.gin_b_clients  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bc_code')   AS bc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bc_bbf_code') AS bc_bbf_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bc_prp_code') AS bc_prp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bc_fullname') AS bc_fullname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bc_box_no') AS bc_box_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bc_done_date') AS bc_done_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bc_done_by') AS bc_done_by,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_b_clients'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
