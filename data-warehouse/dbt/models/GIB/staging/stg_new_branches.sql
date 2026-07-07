-- source: GIB.tq_gis.new_branches  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'sort_code') AS sort_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'branch_desc') AS branch_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'remarks')  AS remarks,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bbr_id')    AS bbr_id,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'new_branches'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
