-- source: GIB.tq_gis.gin_busin_fire_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bfs_code')  AS bfs_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bfs_ipu_code') AS bfs_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bfs_item') AS bfs_item,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bfs_si')    AS bfs_si,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bfs_item_no') AS bfs_item_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bfs_qr_code') AS bfs_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bfs_qsr_code') AS bfs_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_busin_fire_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
