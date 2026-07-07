-- source: GIB.tq_gis.gin_ren_joint_ventures  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'jve_code')  AS jve_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'jve_pol_batch_no') AS jve_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'jve_prp_code') AS jve_prp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'jve_percantage') AS jve_percantage,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_ren_joint_ventures'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
