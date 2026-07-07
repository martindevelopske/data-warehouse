-- source: GIB.tq_gis.gin_reconcile_mapping  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rcmap_code') AS rcmap_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rcmap_mtran_no') AS rcmap_mtran_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rcmap_rcln_code') AS rcmap_rcln_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rcmap_map_code') AS rcmap_map_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rcmap_agn_code') AS rcmap_agn_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_reconcile_mapping'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
