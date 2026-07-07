-- source: GIB.tq_gis.gin_branch_cert_reorder_lvl  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bcr_id')    AS bcr_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bcr_ct_code') AS bcr_ct_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bcr_brn_code') AS bcr_brn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bcr_reorder_level') AS bcr_reorder_level,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_branch_cert_reorder_lvl'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
