-- source: GIB.tq_gis.gin_dispatch_docs_mapping  topic: GIB_tq_gis_medium
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ddm_code')  AS ddm_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ddm_dd_code') AS ddm_dd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ddm_pol_batch_no') AS ddm_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddm_done_by') AS ddm_done_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddm_done_date') AS ddm_done_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ddm_geds_code') AS ddm_geds_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_medium
WHERE source_table = 'gin_dispatch_docs_mapping'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
