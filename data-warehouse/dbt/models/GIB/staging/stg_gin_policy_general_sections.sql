-- source: GIB.tq_gis.gin_policy_general_sections  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pgs_code')  AS pgs_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pgs_dgs_code') AS pgs_dgs_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pgs_pol_batch_no') AS pgs_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pgs_pro_code') AS pgs_pro_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pgs_dhd_code') AS pgs_dhd_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_policy_general_sections'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
